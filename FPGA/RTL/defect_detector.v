`timescale 1ns / 1ps

module defect_detector #(
    parameter [15:0] PROFILE_MAX_UM     = 16'd2000,
    parameter [15:0] PROFILE_DIFF_MAX   = 16'd300,
    parameter signed [15:0] ROLL_LIMIT  = 16'sd1500,
    parameter signed [15:0] PITCH_LIMIT = 16'sd1500
)(
    input  wire               clk,
    input  wire               rst_n,
    input  wire               in_valid,
    input  wire [15:0]        left_filt,
    input  wire [15:0]        right_filt,
    input  wire signed [15:0] roll_filt,
    input  wire signed [15:0] pitch_filt,
    output reg  [3:0]         defect_flags, // [3]=pitch, [2]=roll, [1]=diff, [0]=profile_max
    output reg                defect_any,
    output reg                out_valid
);
    wire [15:0] diff_um = (left_filt >= right_filt) ?
                          (left_filt - right_filt) : (right_filt - left_filt);
    wire [15:0] abs_roll  = roll_filt[15]  ? (~roll_filt + 16'd1)  : roll_filt;
    wire [15:0] abs_pitch = pitch_filt[15] ? (~pitch_filt + 16'd1) : pitch_filt;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            defect_flags <= 4'b0000;
            defect_any   <= 1'b0;
            out_valid    <= 1'b0;
        end else begin
            out_valid <= 1'b0;
            if (in_valid) begin
                defect_flags[0] <= (left_filt > PROFILE_MAX_UM) || (right_filt > PROFILE_MAX_UM);
                defect_flags[1] <= (diff_um > PROFILE_DIFF_MAX);
                defect_flags[2] <= (abs_roll > ROLL_LIMIT);
                defect_flags[3] <= (abs_pitch > PITCH_LIMIT);
                defect_any      <= ((left_filt > PROFILE_MAX_UM) ||
                                    (right_filt > PROFILE_MAX_UM) ||
                                    (diff_um > PROFILE_DIFF_MAX) ||
                                    (abs_roll > ROLL_LIMIT) ||
                                    (abs_pitch > PITCH_LIMIT));
                out_valid       <= 1'b1;
            end
        end
    end
endmodule
