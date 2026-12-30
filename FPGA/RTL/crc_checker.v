`timescale 1ns / 1ps

module crc_checker (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        check_en,
    input  wire [15:0] sequence_number,
    input  wire [31:0] chainage_mm,
    input  wire [15:0] left_profile_um,
    input  wire [15:0] right_profile_um,
    input  wire [15:0] roll_mdeg,
    input  wire [15:0] pitch_mdeg,
    input  wire [7:0]  sensor_status,
    input  wire [15:0] received_crc,
    output reg  [15:0] computed_crc,
    output reg         crc_ok,
    output reg         crc_done
);
    function [15:0] next_crc16;
        input [15:0] crc_in;
        input [7:0]  data_byte;
        integer i;
        reg [15:0] c;
        begin
            c = crc_in ^ {data_byte, 8'h00};
            for (i = 0; i < 8; i = i + 1) begin
                if (c[15])
                    c = (c << 1) ^ 16'h1021;
                else
                    c = c << 1;
            end
            next_crc16 = c;
        end
    endfunction

    reg [15:0] calc;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            computed_crc <= 16'h0000;
            crc_ok       <= 1'b0;
            crc_done     <= 1'b0;
        end else begin
            crc_done <= 1'b0;
            if (check_en) begin
                calc = 16'hFFFF;
                calc = next_crc16(calc, sequence_number[15:8]);
                calc = next_crc16(calc, sequence_number[7:0]);
                calc = next_crc16(calc, chainage_mm[31:24]);
                calc = next_crc16(calc, chainage_mm[23:16]);
                calc = next_crc16(calc, chainage_mm[15:8]);
                calc = next_crc16(calc, chainage_mm[7:0]);
                calc = next_crc16(calc, left_profile_um[15:8]);
                calc = next_crc16(calc, left_profile_um[7:0]);
                calc = next_crc16(calc, right_profile_um[15:8]);
                calc = next_crc16(calc, right_profile_um[7:0]);
                calc = next_crc16(calc, roll_mdeg[15:8]);
                calc = next_crc16(calc, roll_mdeg[7:0]);
                calc = next_crc16(calc, pitch_mdeg[15:8]);
                calc = next_crc16(calc, pitch_mdeg[7:0]);
                calc = next_crc16(calc, sensor_status);

                computed_crc <= calc;
                crc_ok       <= (calc == received_crc);
                crc_done     <= 1'b1;
            end
        end
    end
endmodule
