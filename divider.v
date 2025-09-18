`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.02.2025 16:09:46
// Design Name: 
// Module Name: divider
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

module divider #(parameter n=32,m0=23,e=8,b=127)(A,B,z);

input [n-1:0]A,B;
output reg [31:0]z;
wire [m0+1:0]diff1,diff2,diff3;
reg [e-1:0]m;
reg [m0-1:0]count;
assign diff1={1'b1,A[m0-1:0]}-{{1'b1,B[m0-1:0]}*0};
assign diff2={1'b1,A[m0-1:0]}-{{1'b1,B[m0-1:0]}*1};
assign diff3={1'b1,A[m0-1:0]}-{{1'b1,B[m0-1:0]}*2};
always@(*)
begin
z[n-1]=A[n-1]^B[n-1];
m=A[n-2:m0]-B[n-2:m0];
z[n-2:m0]=m+b;
   if(diff2[m0+1]==1)
    count=diff1[m0-1:0];
    else
    begin
    if(diff3[m0+1]==1)
    count=diff2[m0-1:0];
    else
    count=0;
    end
   z[m0-1:0]=count; 
end
endmodule

