module Adder(
    input logic [31:0] A, B,
    input logic cin,
    output logic [31:0] Sum,
    output logic cout
);
    assign {cout, Sum} = A+B+cin;
endmodule

module Subtracter(
    input logic [31:0] A, B,
    input logic bin,
    output logic [31:0] Diff,
    output logic bout
);
    assign {bout, Diff} = A-B-bin;
endmodule

module Register(
    input logic clk, reset, en,
    input logic [31:0] D,
    output logic [31:0] Q
);
    always_ff @(posedge clk, posedge reset) begin
        if (reset) Q <= '0;
        else if (en) Q <= D;
    end
endmodule