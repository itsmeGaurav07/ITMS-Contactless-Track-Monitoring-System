`timescale 1ns / 1ps

module packet_parser_tb;
    reg         clk;
    reg         rst_n;
    reg  [7:0]  rx_data;
    reg         rx_valid;

    wire [15:0]        sequence_number;
    wire [31:0]        chainage_mm;
    wire [15:0]        left_profile_um;
    wire [15:0]        right_profile_um;
    wire signed [15:0] roll_mdeg;
    wire signed [15:0] pitch_mdeg;
    wire [7:0]         sensor_status;
    wire [15:0]        received_crc;
    wire               packet_valid;

    integer errors;
    reg     packet_seen;

    packet_parser DUT (
        .clk             (clk),
        .rst_n           (rst_n),
        .rx_data         (rx_data),
        .rx_valid        (rx_valid),
        .sequence_number (sequence_number),
        .chainage_mm     (chainage_mm),
        .left_profile_um (left_profile_um),
        .right_profile_um(right_profile_um),
        .roll_mdeg       (roll_mdeg),
        .pitch_mdeg      (pitch_mdeg),
        .sensor_status   (sensor_status),
        .received_crc    (received_crc),
        .packet_valid    (packet_valid)
    );

    // 100 MHz clock
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Latch 1-cycle packet_valid pulse
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            packet_seen <= 1'b0;
        else if (packet_valid)
            packet_seen <= 1'b1;
    end

    task send_byte;
        input [7:0] data;
        begin
            @(negedge clk);
            rx_data  = data;
            rx_valid = 1'b1;
            @(negedge clk);
            rx_valid = 1'b0;
            rx_data  = 8'h00;
        end
    endtask

    initial begin
        errors   = 0;
        rst_n    = 1'b0;
        rx_data  = 8'h00;
        rx_valid = 1'b0;

        $display("================================");
        $display("ITMS PACKET PARSER TEST STARTED");
        $display("================================");

        repeat (5) @(negedge clk);
        rst_n = 1'b1;
        repeat (2) @(negedge clk);

        // 19-byte ITMS test packet
        send_byte(8'hA5); // Header 0
        send_byte(8'h5A); // Header 1
        send_byte(8'h00); // Seq H
        send_byte(8'h0F); // Seq L (15)
        send_byte(8'h00); // Chainage
        send_byte(8'h00);
        send_byte(8'h04);
        send_byte(8'hE2); // 1250 mm
        send_byte(8'h04); // Left H
        send_byte(8'hB0); // Left L (1200 um)
        send_byte(8'h04); // Right H
        send_byte(8'h9C); // Right L (1180 um)
        send_byte(8'h00); // Roll H
        send_byte(8'h96); // Roll L (+150)
        send_byte(8'hFF); // Pitch H
        send_byte(8'hB0); // Pitch L (-80)
        send_byte(8'h03); // Status
        send_byte(8'h12); // CRC H
        send_byte(8'h34); // CRC L

        repeat (3) @(posedge clk);

        if (packet_seen === 1'b1)
            $display("PASS: Packet valid");
        else begin $display("FAIL: Packet valid"); errors = errors + 1; end

        if (sequence_number === 16'h000F)
            $display("PASS: Sequence number");
        else begin $display("FAIL: Sequence number = %h", sequence_number); errors = errors + 1; end

        if (chainage_mm === 32'd1250)
            $display("PASS: Chainage");
        else begin $display("FAIL: Chainage = %d", chainage_mm); errors = errors + 1; end

        if (left_profile_um === 16'd1200)
            $display("PASS: Left profile");
        else begin $display("FAIL: Left profile = %d", left_profile_um); errors = errors + 1; end

        if (right_profile_um === 16'd1180)
            $display("PASS: Right profile");
        else begin $display("FAIL: Right profile = %d", right_profile_um); errors = errors + 1; end

        if (roll_mdeg === 16'sd150)
            $display("PASS: Roll");
        else begin $display("FAIL: Roll = %d", roll_mdeg); errors = errors + 1; end

        if (pitch_mdeg === -16'sd80)
            $display("PASS: Pitch");
        else begin $display("FAIL: Pitch = %d", pitch_mdeg); errors = errors + 1; end

        if (sensor_status === 8'h03)
            $display("PASS: Sensor status");
        else begin $display("FAIL: Sensor status = %h", sensor_status); errors = errors + 1; end

        if (received_crc === 16'h1234)
            $display("PASS: CRC extraction");
        else begin $display("FAIL: CRC = %h", received_crc); errors = errors + 1; end

        $display("--------------------------------");
        if (errors == 0)
            $display("ALL TESTS PASSED: 9/9");
        else
            $display("TEST FAILED: %0d ERRORS", errors);
        $display("--------------------------------");
        $finish;
    end
endmodule
