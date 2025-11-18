`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/15/2025 08:56:43 PM
// Design Name: 
// Module Name: numbes
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module numbes(
    input clk,
    input btn,
    input btn2,
    output reg ledP,
    output reg a,
    output reg b,
    output reg c,
    output reg d,
    output reg e,
    output reg f,
    output reg g
    );
    reg start_counting = 0;
    reg led_on = 0;
    reg just_finished = 0;
    
    reg  [6:0]  seg7;
    reg [21:0] ledC = 0;
    reg [22:0] count = 0;
    reg [3:0] seconds = 0;
    
    always @ (posedge(clk)) begin
    count <= count + 1;
    ledC <= ledC +1;
    
    if (count == 22'd0)begin
    seconds <= seconds + 1;
    end
    
    if (btn == 1) begin
    start_counting <= 1;
    seconds <= 0;
    just_finished = 0;
    ledC = 0;
    end
    
    if (start_counting == 1 && seconds == 10)  begin
    just_finished = 1;
    start_counting <= 0;
    end
    
    
    
    if (btn2 == 1)begin
    start_counting <= 0;
    seconds <= 0;
    just_finished = 0;
    end 
    ledP <= 1'b0;

        if (start_counting == 1 && seconds < 10) begin
            if (ledC == 21'd0) begin
                led_on <= ~led_on;
            end
            ledP <= led_on;
        end
        else if (just_finished == 1) begin
            ledP <= 1'b1;
        end
    
    end
    
    
    
    always @(*) begin
    if(start_counting)begin
    seg7 = 0;
        case(seconds)
         4'd9: begin
            seg7= 7'h7E;
        end
        4'd8: begin
           seg7 = 7'h30;
        end
        4'd7: begin
            seg7 = 7'h6D;
        end
        4'd6: begin
            seg7 = 7'h79;
        end
        4'd5: begin
            seg7 = 7'h33;
        end
        4'd4: begin
            seg7 = 7'h5B;
        end
        4'd3: begin
            seg7 = 7'h5f;
            end
        4'd2: begin
            seg7 = 7'h70;
            end
        4'd1: begin
            seg7 = 7'h7F;
            end
        4'd0: begin
            seg7 = 7'h73;
            end        
        default: begin
        seg7 = 7'h7E;
        end            
        endcase
        end else begin
        seg7 = 7'h7E;
    end
    end
    always @(*) begin
        a = seg7[6];
        b = seg7[5];
        c = seg7[4];
        d = seg7[3];
        e = seg7[2];
        f = seg7[1];
        g = seg7[0];
    end

endmodule
