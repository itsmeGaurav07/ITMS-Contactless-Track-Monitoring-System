`timescale 1ns / 1ps

module distance_accumulator #(
    parameter integer MM_PER_PULSE = 5
)(
    input  wire        clk,
    input  wire        rst_n,
    input  wire        step_pulse,
    input  wire        direction,
    output reg  [31:0] total_distance_mm
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            total_distance_mm <= 32'd0;
        end else if (step_pulse) begin
            if (direction)
                total_distance_mm <= total_distance_mm + MM_PER_PULSE;
            else if (total_distance_mm >= MM_PER_PULSE)
                total_distance_mm <= total_distance_mm - MM_PER_PULSE;
            else
                total_distance_mm <= 32'd0;
        end
    end
endmodule
