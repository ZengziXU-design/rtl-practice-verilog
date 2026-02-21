//////////////////////////////////////////////////////////////////////////
// This file contains the implementation of basic arithmetic operations in Verilog.
// It includes addition, subraction, multiplication, and division modules.
/////////////////////////////////////////////////////////////////////////

`ifndef ARITHMETIC_V
`define ARITHMETIC_V


module N_bit_full_adder #(
    parameter int N_bit = 1
)(
    input  logic [N_bit-1:0] a,
    input  logic [N_bit-1:0] b,
    output logic [N_bit-1:0] out,
    input  logic cin,
    output logic cout
);

    assign {cout, out} = a + b + {  {(N_bit-1){1'b0}}, cin  };

endmodule


module N_bit_simple_adder #(
    parameter int N_bit = 1
)(
    input  logic [N_bit-1:0] a,
    input  logic [N_bit-1:0] b,
    output logic [N_bit-1:0] out
);

    assign out = a + b;

endmodule


module N_bit_subtractor #(
    parameter int N_bit = 1
)(
    input  logic [N_bit-1:0] a,
    input  logic [N_bit-1:0] b,
    output logic [N_bit-1:0] out
);

    assign out = a - b;

endmodule


`endif