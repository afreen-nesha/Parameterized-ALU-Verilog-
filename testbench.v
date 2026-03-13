`timescale 1ns/1ps

module alu_tb;

parameter WIDTH = 8;

reg [WIDTH-1:0] A;
reg [WIDTH-1:0] B;
reg [2:0] opcode;

wire [WIDTH-1:0] result;
wire Z, C, N, V;

integer errors = 0;

alu #(WIDTH) DUT (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .Z(Z),
    .C(C),
    .N(N),
    .V(V)
);

initial begin

    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);

    $display("Starting ALU Tests");

    // ADD
    A = 10; B = 5; opcode = 3'b000; #10;
    if(result != 15) begin
        $display("ADD ERROR");
        errors = errors + 1;
    end

    // SUB
    A = 10; B = 3; opcode = 3'b001; #10;
    if(result != 7) begin
        $display("SUB ERROR");
        errors = errors + 1;
    end

    // AND
    A = 6; B = 3; opcode = 3'b010; #10;
    if(result != (6 & 3)) begin
        $display("AND ERROR");
        errors = errors + 1;
    end

    // OR
    A = 6; B = 3; opcode = 3'b011; #10;
    if(result != (6 | 3)) begin
        $display("OR ERROR");
        errors = errors + 1;
    end

    // XOR
    A = 6; B = 3; opcode = 3'b100; #10;
    if(result != (6 ^ 3)) begin
        $display("XOR ERROR");
        errors = errors + 1;
    end

    // NOT
    A = 8'b10101010; opcode = 3'b101; #10;
    if(result != ~8'b10101010) begin
        $display("NOT ERROR");
        errors = errors + 1;
    end

    // SHIFT LEFT
    A = 4; opcode = 3'b110; #10;
    if(result != 8) begin
        $display("SHIFT LEFT ERROR");
        errors = errors + 1;
    end

    // SHIFT RIGHT
    A = 8; opcode = 3'b111; #10;
    if(result != 4) begin
        $display("SHIFT RIGHT ERROR");
        errors = errors + 1;
    end

    if(errors == 0)
        $display("ALL TESTS PASSED");
    else
        $display("TOTAL ERRORS = %d", errors);

    $finish;

end

endmodule