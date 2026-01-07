`timescale 1ns / 1ps

module alu (
    input  [7:0] A,
    input  [7:0] B,
    input  [2:0] opcode,
    output reg [7:0] result,
    output reg carry,
    output zero
);

    always @(*) begin
        carry  = 1'b0;
        result = 8'b0;

        case (opcode)
            3'b000: begin // ADD
                {carry, result} = A + B;
            end

            3'b001: begin // SUB
                {carry, result} = A - B;
            end

            3'b010: result = A & B; // AND
            3'b011: result = A | B; // OR
            3'b100: result = A ^ B; // XOR
            3'b101: result = ~A;    // NOT
            3'b110: result = (A < B) ? 8'd1 : 8'd0; // SLT
            3'b111: result = A;     // PASS A

            default: result = 8'b0;
        endcase
    end

    assign zero = (result == 8'b0);

endmodule
