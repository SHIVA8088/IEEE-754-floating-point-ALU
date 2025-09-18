`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.02.2025 15:33:16
// Design Name: 
// Module Name: ALU_IEEE754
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

module ALU_IEEE754 #(parameter n=32,m=23,e=8,B=127,o=255)(input [n-1:0] a, b, input [2:0] select, output reg [n-1:0] out, output reg ovrf, undrf);

wire [n-1:0] mult_out, add_out, sub_out, cmp_out,div_out;
wire mult_ovrf, mult_undrf, add_ovrf, add_undrf, sub_ovrf, sub_undrf;


// Instantiate modules
MULTIPLIER #(n,m,e,B,o) mult_inst(a, b, mult_out, mult_ovrf, mult_undrf);
ADDER_1 add_inst(a, b, add_out, add_ovrf, add_undrf);
ADDER_1 sub_inst(a, {~b[n-1], b[n-2:0]}, sub_out, sub_ovrf, sub_undrf);
comparator #(n,m) cmp_inst(a, b, cmp_out);
divider #(n,m,e,B) div(a,b,div_out);


always @(*) begin
    case (select)
        3'b000: begin  // Multiplication
            out = mult_out;
            ovrf = mult_ovrf;
            undrf = mult_undrf;
        end
        3'b001: begin  // Addition
            out = add_out;
            ovrf = add_ovrf;
            undrf = add_undrf;
        end
        3'b010: begin  // Subtraction
            out = sub_out;
            ovrf = sub_ovrf;
            undrf = sub_undrf;
        end
        3'b011: begin  // Comparison
            out = cmp_out;
            ovrf = 0;
            undrf = 0;
        end
         3'b100: begin  // division
            out =div_out ;
            ovrf = 0;
            undrf = 0;
        end
       default: begin
            out = 32'b0;
            ovrf = 0;
            undrf = 0;
        end
    endcase
end

endmodule

