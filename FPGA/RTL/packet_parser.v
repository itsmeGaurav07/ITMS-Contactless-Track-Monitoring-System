`timescale 1ns / 1ps

module packet_parser (
    input  wire               clk,
    input  wire               rst_n,
    input  wire [7:0]         rx_data,
    input  wire               rx_valid,
    output reg  [15:0]        sequence_number,
    output reg  [31:0]        chainage_mm,
    output reg  [15:0]        left_profile_um,
    output reg  [15:0]        right_profile_um,
    output reg  signed [15:0] roll_mdeg,
    output reg  signed [15:0] pitch_mdeg,
    output reg  [7:0]         sensor_status,
    output reg  [15:0]        received_crc,
    output reg                packet_valid
);
    localparam [1:0]
        WAIT_A5 = 2'b00,
        WAIT_5A = 2'b01,
        RECEIVE = 2'b10;

    reg [1:0] state;
    reg [4:0] byte_count;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state            <= WAIT_A5;
            byte_count       <= 5'd0;
            sequence_number  <= 16'd0;
            chainage_mm      <= 32'd0;
            left_profile_um  <= 16'd0;
            right_profile_um <= 16'd0;
            roll_mdeg        <= 16'sd0;
            pitch_mdeg       <= 16'sd0;
            sensor_status    <= 8'd0;
            received_crc     <= 16'd0;
            packet_valid     <= 1'b0;
        end else begin
            packet_valid <= 1'b0;

            if (rx_valid) begin
                case (state)
                    WAIT_A5: begin
                        if (rx_data == 8'hA5)
                            state <= WAIT_5A;
                    end

                    WAIT_5A: begin
                        if (rx_data == 8'h5A) begin
                            state      <= RECEIVE;
                            byte_count <= 5'd0;
                        end else if (rx_data == 8'hA5) begin
                            state <= WAIT_5A;
                        end else begin
                            state <= WAIT_A5;
                        end
                    end

                    RECEIVE: begin
                        case (byte_count)
                            5'd0:  sequence_number[15:8]  <= rx_data;
                            5'd1:  sequence_number[7:0]   <= rx_data;
                            5'd2:  chainage_mm[31:24]     <= rx_data;
                            5'd3:  chainage_mm[23:16]     <= rx_data;
                            5'd4:  chainage_mm[15:8]      <= rx_data;
                            5'd5:  chainage_mm[7:0]       <= rx_data;
                            5'd6:  left_profile_um[15:8]  <= rx_data;
                            5'd7:  left_profile_um[7:0]   <= rx_data;
                            5'd8:  right_profile_um[15:8] <= rx_data;
                            5'd9:  right_profile_um[7:0]  <= rx_data;
                            5'd10: roll_mdeg[15:8]        <= rx_data;
                            5'd11: roll_mdeg[7:0]         <= rx_data;
                            5'd12: pitch_mdeg[15:8]       <= rx_data;
                            5'd13: pitch_mdeg[7:0]        <= rx_data;
                            5'd14: sensor_status          <= rx_data;
                            5'd15: received_crc[15:8]     <= rx_data;
                            5'd16: begin
                                received_crc[7:0] <= rx_data;
                                packet_valid      <= 1'b1;
                                byte_count        <= 5'd0;
                                state             <= WAIT_A5;
                            end
                            default: begin
                                byte_count <= 5'd0;
                                state      <= WAIT_A5;
                            end
                        endcase

                        if (byte_count < 5'd16)
                            byte_count <= byte_count + 5'd1;
                    end

                    default: state <= WAIT_A5;
                endcase
            end
        end
    end
endmodule
