`timescale 1ns / 1ps

module alu_tb;

    reg  [7:0] A;
    reg  [7:0] B;
    reg  [2:0] opcode;
    wire [7:0] result;
    wire carry;
    wire zero;

    // Instantiate ALU
    alu dut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .carry(carry),
        .zero(zero)
    );

    initial begin
        // Dump waveform
        $dumpfile("/mnt/d/MyLinuxProjects/alu_vlsi_project/sim/alu.vcd");
        $dumpvars(0, alu_tb);

        // Test ADD
        A = 8'd10; B = 8'd5; opcode = 3'b000;
        #10;

        // Test SUB
        A = 8'd10; B = 8'd3; opcode = 3'b001;
        #10;

        // Test AND
        A = 8'b10101010; B = 8'b11001100; opcode = 3'b010;
        #10;

        // Test OR
        opcode = 3'b011;
        #10;

        // Test XOR
        opcode = 3'b100;
        #10;

        // Test NOT
        A = 8'b00001111; opcode = 3'b101;
        #10;

        // Test SLT
        A = 8'd4; B = 8'd9; opcode = 3'b110;
        #10;

        // Test PASS A
        A = 8'hAA; opcode = 3'b111;
        #10;

        $finish;
    end

endmodule
