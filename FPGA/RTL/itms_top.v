`timescale 1ns / 1ps

module itms_top (
    input  wire clk,
    input  wire rst_n,
    input  wire uart_rx_pin,
    input  wire enc_a,
    input  wire enc_b,
    output wire defect_any,
    output wire crc_ok_led,
    output wire sample_trigger_led
);
    // Internal FIFO & defect-flag signals (connect to AXI-Lite in Stage 5)
    wire         fifo_rd_en   = 1'b0;
    wire [127:0] fifo_rd_data;
    wire         fifo_empty;
    wire         fifo_full;
    wire [3:0]   defect_flags;

    // UART -> Parser
    wire [7:0] rx_data;
    wire       rx_valid;

    // Parser signals
    wire [15:0]        seq_num;
    wire [31:0]        chainage_mm;
    wire [15:0]        left_profile_um;
    wire [15:0]        right_profile_um;
    wire signed [15:0] roll_mdeg;
    wire signed [15:0] pitch_mdeg;
    wire [7:0]         sensor_status;
    wire [15:0]        received_crc;
    wire               packet_valid;

    // CRC signals
    wire [15:0] computed_crc;
    wire        crc_ok;
    wire        crc_done;

    // Encoder & Distance signals
    wire        step_pulse;
    wire        direction;
    wire [31:0] encoder_distance_mm;
    wire        sample_trigger;

    // Filter & Defect signals
    wire [15:0]        left_filt;
    wire [15:0]        right_filt;
    wire signed [15:0] roll_filt;
    wire signed [15:0] pitch_filt;
    wire               filt_valid;
    wire               defect_out_valid;

    uart_rx #(
        .CLK_FREQ_HZ(100_000_000),
        .BAUD_RATE  (115200)
    ) u_uart_rx (
        .clk      (clk),
        .rst_n    (rst_n),
        .rx_serial(uart_rx_pin),
        .rx_data  (rx_data),
        .rx_valid (rx_valid)
    );

    packet_parser u_packet_parser (
        .clk             (clk),
        .rst_n           (rst_n),
        .rx_data         (rx_data),
        .rx_valid        (rx_valid),
        .sequence_number (seq_num),
        .chainage_mm     (chainage_mm),
        .left_profile_um (left_profile_um),
        .right_profile_um(right_profile_um),
        .roll_mdeg       (roll_mdeg),
        .pitch_mdeg      (pitch_mdeg),
        .sensor_status   (sensor_status),
        .received_crc    (received_crc),
        .packet_valid    (packet_valid)
    );

    crc_checker u_crc_checker (
        .clk             (clk),
        .rst_n           (rst_n),
        .check_en        (packet_valid),
        .sequence_number (seq_num),
        .chainage_mm     (chainage_mm),
        .left_profile_um (left_profile_um),
        .right_profile_um(right_profile_um),
        .roll_mdeg       (roll_mdeg),
        .pitch_mdeg      (pitch_mdeg),
        .sensor_status   (sensor_status),
        .received_crc    (received_crc),
        .computed_crc    (computed_crc),
        .crc_ok          (crc_ok),
        .crc_done        (crc_done)
    );

    encoder_sync u_encoder_sync (
        .clk       (clk),
        .rst_n     (rst_n),
        .enc_a     (enc_a),
        .enc_b     (enc_b),
        .step_pulse(step_pulse),
        .direction (direction)
    );

    distance_accumulator #(
        .MM_PER_PULSE(5)
    ) u_distance_acc (
        .clk              (clk),
        .rst_n            (rst_n),
        .step_pulse       (step_pulse),
        .direction        (direction),
        .total_distance_mm(encoder_distance_mm)
    );

    measurement_trigger #(
        .INTERVAL_MM(250)
    ) u_meas_trigger (
        .clk              (clk),
        .rst_n            (rst_n),
        .total_distance_mm(encoder_distance_mm),
        .sample_trigger   (sample_trigger)
    );

    signal_filter u_signal_filter (
        .clk       (clk),
        .rst_n     (rst_n),
        .data_valid(crc_done && crc_ok),
        .left_in   (left_profile_um),
        .right_in  (right_profile_um),
        .roll_in   (roll_mdeg),
        .pitch_in  (pitch_mdeg),
        .left_filt (left_filt),
        .right_filt(right_filt),
        .roll_filt (roll_filt),
        .pitch_filt(pitch_filt),
        .filt_valid(filt_valid)
    );

    defect_detector u_defect_detector (
        .clk         (clk),
        .rst_n       (rst_n),
        .in_valid    (filt_valid),
        .left_filt   (left_filt),
        .right_filt  (right_filt),
        .roll_filt   (roll_filt),
        .pitch_filt  (pitch_filt),
        .defect_flags(defect_flags),
        .defect_any  (defect_any),
        .out_valid   (defect_out_valid)
    );

    // Pack 128-bit measurement record:
    // [127:112] seq_num | [111:80] chainage_mm | [79:64] left_filt |
    // [63:48] right_filt | [47:32] roll_filt | [31:16] pitch_filt |
    // [15:8] sensor_status | [7:4] defect_flags | [3:0] {3'b0, defect_any}
    wire [127:0] record_in = {
        seq_num,
        chainage_mm,
        left_filt,
        right_filt,
        roll_filt,
        pitch_filt,
        sensor_status,
        defect_flags,
        3'b000,
        defect_any
    };

    measurement_fifo #(
        .DATA_WIDTH(128),
        .DEPTH     (128),
        .ADDR_WIDTH(7)
    ) u_meas_fifo (
        .clk    (clk),
        .rst_n  (rst_n),
        .wr_en  (defect_out_valid),
        .wr_data(record_in),
        .rd_en  (fifo_rd_en),
        .rd_data(fifo_rd_data),
        .full   (fifo_full),
        .empty  (fifo_empty),
        .count  ()
    );

    assign crc_ok_led         = crc_ok;
    assign sample_trigger_led = sample_trigger;
endmodule
