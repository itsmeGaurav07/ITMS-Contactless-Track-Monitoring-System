
`timescale 1ns / 1ps

module uart_rx_tb;

    reg clk;
    reg rst_n;
    reg rx_serial;

    wire [7:0] rx_data;
    wire rx_valid;

    localparam CLK_PERIOD = 10;
    localparam BIT_PERIOD = 8680;

    integer errors;

    // DUT
    uart_rx #(
        .CLK_FREQ_HZ(100_000_000),
        .BAUD_RATE(115200)
    ) DUT (
        .clk(clk),
        .rst_n(rst_n),
        .rx_serial(rx_serial),
        .rx_data(rx_data),
        .rx_valid(rx_valid)
    );

    // 100 MHz clock
    initial begin
        clk = 0;
        forever #(CLK_PERIOD/2) clk = ~clk;
    end

    // UART transmitter task
    task send_byte;
        input [7:0] data;
        integer i;
        begin
            // Start bit
            rx_serial = 0;
            #(BIT_PERIOD);

            // Eight data bits, LSB first
            for (i = 0; i < 8; i = i + 1) begin
                rx_serial = data[i];
                #(BIT_PERIOD);
            end

            // Stop bit
            rx_serial = 1;
            #(BIT_PERIOD);
        end
    endtask

    // Send and verify one byte
    task test_byte;
        input [7:0] expected;
        begin
            fork
                begin
                    send_byte(expected);
                end

                begin
                    @(posedge rx_valid);
                    #1;

                    if (rx_data === expected) begin
                        $display(
                            "PASS: Expected=%h Received=%h",
                            expected, rx_data
                        );
                    end
                    else begin
                        $display(
                            "FAIL: Expected=%h Received=%h",
                            expected, rx_data
                        );
                        errors = errors + 1;
                    end
                end
            join

            // Allow receiver to return to IDLE
            #(BIT_PERIOD);
        end
    endtask

    // Main test sequence
    initial begin

        errors = 0;
        rst_n = 0;
        rx_serial = 1;

        #200;
        rst_n = 1;

        #(BIT_PERIOD);

        $display("--------------------------------");
        $display("ITMS UART RECEIVER TEST STARTED");
        $display("--------------------------------");

        test_byte(8'hA5);
        test_byte(8'h3C);
        test_byte(8'h00);
        test_byte(8'hFF);

        #(BIT_PERIOD);

        $display("--------------------------------");

        if (errors == 0)
            $display("ALL UART TESTS PASSED");
        else
            $display("UART TEST FAILED: %0d errors", errors);

        $display("--------------------------------");

        $finish;
    end

endmodule
