`timescale 1ns / 1ps

module measurement_trigger #(
    parameter integer INTERVAL_MM = 250
)(
    input  wire        clk,
    input  wire        rst_n,
    input  wire [31:0] total_distance_mm,
    output reg         sample_trigger
);
    reg [31:0] last_trigger_mm;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            last_trigger_mm <= 32'd0;
            sample_trigger  <= 1'b0;
        end else begin
            sample_trigger <= 1'b0;
            if (total_distance_mm >= (last_trigger_mm + INTERVAL_MM)) begin
                last_trigger_mm <= last_trigger_mm + INTERVAL_MM;
                sample_trigger  <= 1'b1;
            end
        end
    end
endmodule
