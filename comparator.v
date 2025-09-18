`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.02.2025 16:06:26
// Design Name: 
// Module Name: comparator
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
module comparator #(parameter N=32,M=23,exp=N-M-1)(input[N-1:0] a,b,output reg [N-1:0]out );

reg grt,lst,eql; 
wire sign_a,sign_b;
wire [N-2:M] exp_a,exp_b;
wire [M-1:0] mant_a,mant_b;
wire [exp:0] exp_diff;
wire [M:0] mant_diff;


assign exp_diff = a[N-2:M] - b[N-2:M];
assign Mant_diff = a[M-1:0] - b[M-1:0];
assign sign_a = a[N-1];
assign sign_b = b[N-1];
assign exp_a = a[N-2:M];
assign exp_b = b[N-2:M];
assign Mant_a = a[M-1:0];
assign Mant_b = b[M-1:0];


always@(*) begin
    if((sign_a ^ sign_b))
        begin
            if(~sign_a && sign_b)
                begin
               grt=1;
               lst=0;
               eql=0;
                end
            else
                begin
               grt=0;
               lst=1;
               eql=0;
                end
        end
    else
         begin
             if(!(exp_a^exp_b))
                   begin
                     if(!(Mant_a^Mant_b))
                            begin
                          grt=0;
                        lst=0;
                          eql=1;
                          end
                           else
                            begin
                            grt = (mant_diff[M])?1'b0:1'b1;
                            lst= (mant_diff[M])?1'b1:1'b0;
                            eql = 1'b0;
                            end
                    end
            else
                begin
                grt = (exp_diff[exp])?1'b0:1'b1;
                lst= (exp_diff[exp])?1'b1:1'b0;
                eql = 0;
                end
        end
    if (grt) 
        out = 32'h3F800000;  // 1.0 in IEEE 754
    else if (lst) 
        out = 32'h40000000;  // 2.0 in IEEE 754
    else if (eql) 
        out = 32'h40400000;  // 3.0 in IEEE 754
    else 
        out = 32'h00000000;  // Default to zero     
        
end

endmodule
