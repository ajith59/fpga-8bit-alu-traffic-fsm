// 8-bit ALU (Arithmetic Logic Unit)
// Think of this as a calculator chip
// It takes two 8-bit numbers and does math/logic
module alu (
    input  [7:0] A,        // First 8-bit number (like pressing a number on calculator)
    input  [7:0] B,        // Second 8-bit number
    input  [2:0] opcode,   // 3-bit command (tells ALU what operation to do)
    output reg [7:0] result, // 8-bit answer
    output zero,           // Flag: result is zero? (1=yes, 0=no)
    output carry_out,      // Flag: did addition go above 255? (1=yes)
    output overflow        // Flag: did signed number go wrong? (1=yes)
);

// We use 9 bits internally to catch carry (extra bit beyond 8)
reg [8:0] temp;

// Give names to opcodes so code is easy to read
// Instead of remembering 000=ADD, we just write ADD
parameter ADD = 3'b000;  // 000 in binary = ADD
parameter SUB = 3'b001;  // 001 in binary = SUBTRACT
parameter AND = 3'b010;  // 010 in binary = AND
parameter OR  = 3'b011;  // 011 in binary = OR
parameter XOR = 3'b100;  // 100 in binary = XOR
parameter SHL = 3'b101;  // 101 in binary = SHIFT LEFT
parameter SHR = 3'b110;  // 110 in binary = SHIFT RIGHT

// always @(*) means: run this block whenever any input changes
// This is COMBINATIONAL logic (no clock needed, instant output)
always @(*) begin
    temp = 9'b0; // reset temp to 0 before each operation

    case (opcode)  // check which operation is requested
        ADD: temp = A + B;         // add A and B
        SUB: temp = A - B;         // subtract B from A
        AND: temp = A & B;         // AND each bit
        OR : temp = A | B;         // OR each bit
        XOR: temp = A ^ B;         // XOR each bit
        SHL: temp = A << 1;        // shift A left by 1 bit (multiply by 2)
        SHR: temp = A >> 1;        // shift A right by 1 bit (divide by 2)
        default: temp = 9'b0;      // if unknown opcode, output 0
    endcase

    result = temp[7:0]; // take only lower 8 bits as result
end

// assign = continuous connection (like a wire)
assign carry_out = temp[8]; // 9th bit = carry out

assign zero = (result == 8'b0); // 1 if result is zero, else 0

// Overflow happens when:
// ADD: two positives give negative, or two negatives give positive
// SUB: positive minus negative gives negative (or vice versa)
assign overflow =
    (opcode == ADD) ? (~A[7] & ~B[7] & result[7]) | (A[7] & B[7] & ~result[7]) :
    (opcode == SUB) ? (~A[7] &  B[7] & result[7]) | (A[7] & ~B[7] & ~result[7]) :
    1'b0; // no overflow for logic operations

endmodule
