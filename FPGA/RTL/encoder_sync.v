`timescale 1ns / 1ps

module encoder_sync (
    input  wire clk,
    input  wire rst_n,
    input  wire enc_a,
    input  wire enc_b,
    output reg  step_pulse,
    output reg  direction   // 1 = forward, 0 = reverse
);
    reg [2:0] sync_a, sync_b;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sync_a     <= 3'b000;
            sync_b     <= 3'b000;
            step_pulse <= 1'b0;
            direction  <= 1'b1;
        end else begin
            sync_a     <= {sync_a[1:0], enc_a};
            sync_b     <= {sync_b[1:0], enc_b};
            step_pulse <= 1'b0;

            // Rising edge on A
            if (sync_a[2:1] == 2'b01) begin
                step_pulse <= 1'b1;
                direction  <= ~sync_b[1];
            end
        end
    end
endmodule
