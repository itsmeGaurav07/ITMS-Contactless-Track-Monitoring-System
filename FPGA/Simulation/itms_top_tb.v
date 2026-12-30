`timescale 1ns / 1ps

module itms_top_tb;
    reg         clk;
    reg         rst_n;
    reg         uart_rx_pin;
    reg         enc_a;
    reg         enc_b;
    reg         fifo_rd_en;

    wire [127:0] fifo_rd_data;
    wire         fifo_empty;
    wire         fifo_full;
    wire [3:0]   defect_flags;
    wire         defect_any;
    wire         crc_ok_led;
    wire         sample_trigger_led;

    localparam BIT_PERIOD = 8680; // 115200 baud

    itms_top DUT (
        .clk               (clk),
        .rst_n             (rst_n),
        .uart_rx_pin       (uart_rx_pin),
        .enc_a             (enc_a),
        .enc_b             (enc_b),
        .fifo_rd_en        (fifo_rd_en),
        .fifo_rd_data      (fifo_rd_data),
        .fifo_empty        (fifo_empty),
        .fifo_full         (fifo_full),
        .defect_flags      (defect_flags),
        .defect_any        (defect_any),
        .crc_ok_led        (crc_ok_led),
        .sample_trigger_led(sample_trigger_led)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    task uart_send_byte;
        input [7:0] data;
        integer i;
        begin
            uart_rx_pin = 1'b0; // Start bit
            #(BIT_PERIOD);
            for (i = 0; i < 8; i = i + 1) begin
                uart_rx_pin = data[i];
                #(BIT_PERIOD);
            end
            uart_rx_pin = 1'b1; // Stop bit
            #(BIT_PERIOD);
        end
    endtask

    initial begin
        rst_n       = 1'b0;
        uart_rx_pin = 1'b1;
        enc_a       = 1'b0;
        enc_b       = 1'b0;
        fifo_rd_en  = 1'b0;

        #100;
        rst_n = 1'b1;
        #100;

        // Send 19-byte ITMS frame over UART
        uart_send_byte(8'hA5);                        // Header 0
        uart_send_byte(8'h5A);                        // Header 1
        uart_send_byte(8'h00); uart_send_byte(8'h01); // seq = 1
        uart_send_byte(8'h00); uart_send_byte(8'h00);
        uart_send_byte(8'h00); uart_send_byte(8'hFA); // chainage = 250 mm
        uart_send_byte(8'h04); uart_send_byte(8'hB0); // left = 1200 um
        uart_send_byte(8'h04); uart_send_byte(8'h9C); // right = 1180 um
        uart_send_byte(8'h00); uart_send_byte(8'h96); // roll = +150 mdeg
        uart_send_byte(8'hFF); uart_send_byte(8'hB0); // pitch = -80 mdeg
        uart_send_byte(8'h03);                        // status = 0x03
        uart_send_byte(8'hB9); uart_send_byte(8'hEE); // valid CRC-16/CCITT-FALSE (0xB9EE)

        #1000;
        $display("ITMS TOP SIM DONE | crc_ok_led=%b | fifo_empty=%b", crc_ok_led, fifo_empty);
        $finish;
    end
endmodule
