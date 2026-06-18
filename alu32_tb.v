`timescale 1ns/1ps

module alu32_tb;

reg [31:0] A;
reg [31:0] B;
reg [3:0] ALU_Sel;

wire [31:0] Result;

alu32 uut(
    .A(A),
    .B(B),
    .ALU_Sel(ALU_Sel),
    .Result(Result)
);

initial
begin
    $dumpfile("alu32.vcd");
    $dumpvars(0, alu32_tb);

    A = 32'd20;
    B = 32'd10;

    ALU_Sel = 4'b0000; #10;   // Addition
    ALU_Sel = 4'b0001; #10;   // Subtraction
    ALU_Sel = 4'b0010; #10;   // AND
    ALU_Sel = 4'b0011; #10;   // OR
    ALU_Sel = 4'b0100; #10;   // XOR
    ALU_Sel = 4'b0101; #10;   // NOT
    ALU_Sel = 4'b0110; #10;   // Shift Left
    ALU_Sel = 4'b0111; #10;   // Shift Right
    ALU_Sel = 4'b1000; #10;   // Comparison

    $finish;
end

endmodule