`timescale 1ns / 1ps

module signal_filter (
    input  wire               clk,
    input  wire               rst_n,
    input  wire               data_valid,
    input  wire [15:0]        left_in,
    input  wire [15:0]        right_in,
    input  wire signed [15:0] roll_in,
    input  wire signed [15:0] pitch_in,
    output reg  [15:0]        left_filt,
    output reg  [15:0]        right_filt,
    output reg  signed [15:0] roll_filt,
    output reg  signed [15:0] pitch_filt,
    output reg                filt_valid
);
    reg [15:0]        l0, l1, l2, l3;
    reg [15:0]        r0, r1, r2, r3;
    reg signed [15:0] rl0, rl1, rl2, rl3;
    reg signed [15:0] p0, p1, p2, p3;

    wire [17:0]        l_sum  = l0 + l1 + l2 + l3;
    wire [17:0]        r_sum  = r0 + r1 + r2 + r3;
    wire signed [17:0] rl_sum = rl0 + rl1 + rl2 + rl3;
    wire signed [17:0] p_sum  = p0 + p1 + p2 + p3;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            l0 <= 0; l1 <= 0; l2 <= 0; l3 <= 0;
            r0 <= 0; r1 <= 0; r2 <= 0; r3 <= 0;
            rl0 <= 0; rl1 <= 0; rl2 <= 0; rl3 <= 0;
            p0 <= 0; p1 <= 0; p2 <= 0; p3 <= 0;
            left_filt  <= 16'd0;
            right_filt <= 16'd0;
            roll_filt  <= 16'sd0;
            pitch_filt <= 16'sd0;
            filt_valid <= 1'b0;
        end else begin
            filt_valid <= 1'b0;
            if (data_valid) begin
                l3 <= l2; l2 <= l1; l1 <= l0; l0 <= left_in;
                r3 <= r2; r2 <= r1; r1 <= r0; r0 <= right_in;
                rl3 <= rl2; rl2 <= rl1; rl1 <= rl0; rl0 <= roll_in;
                p3 <= p2; p2 <= p1; p1 <= p0; p0 <= pitch_in;

                left_filt  <= (l0 + l1 + l2 + left_in) >> 2;
                right_filt <= (r0 + r1 + r2 + right_in) >> 2;
                roll_filt  <= ($signed(rl0) + $signed(rl1) + $signed(rl2) + $signed(roll_in)) >>> 2;
                pitch_filt <= ($signed(p0) + $signed(p1) + $signed(p2) + $signed(pitch_in)) >>> 2;
                filt_valid <= 1'b1;
            end
        end
    end
endmodule
