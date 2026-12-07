// =============================================
// ALU Testbench
// This is NOT real hardware ? it is a TEST SCRIPT
// It feeds inputs to the ALU and checks outputs
// Like a teacher giving exam questions
// =============================================

`timescale 1ns/1ps  // 1 unit of time = 1 nanosecond, precision = 1 picosecond

module alu_tb; // testbench has no inputs or outputs

    // Declare test signals (reg = we control these)
    reg  [7:0] A;       // test input A
    reg  [7:0] B;       // test input B
    reg  [2:0] opcode;  // test opcode

    // Declare output signals (wire = ALU drives these)
    wire [7:0] result;
    wire zero;
    wire carry_out;
    wire overflow;

    // Connect our testbench to the ALU module
    // uut = Unit Under Test (common name in testbenches)
    alu uut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .zero(zero),
        .carry_out(carry_out),
        .overflow(overflow)
    );

    // task = reusable block of code (like a function)
    // We call this task for every test case
    task check;
        input [7:0] a, b;       // inputs to send
        input [2:0] op;         // operation to test
        input [7:0] expected;   // what we expect the result to be
        begin
            A = a;
            B = b;
            opcode = op;
            #10; // wait 10ns for ALU to compute

            // Print result and say PASS or FAIL
            $display("OP=%b | A=%3d B=%3d | Result=%3d | Zero=%b Carry=%b Overflow=%b | %s",
                op, a, b, result, zero, carry_out, overflow,
                (result === expected) ? "PASS" : "FAIL");
        end
    endtask

    // initial = runs once at start of simulation
    initial begin
        $display("========== ALU TESTBENCH START ==========");

        // --- ADD tests ---
        $display("--- ADD ---");
        check(8'd15,  8'd10,  3'b000, 8'd25);   // 15+10 = 25 (normal)
        check(8'd255, 8'd1,   3'b000, 8'd0);    // 255+1 = 0 (carry out!)
        check(8'd127, 8'd1,   3'b000, 8'd128);  // overflow: +127+1 = -128

        // --- SUB tests ---
        $display("--- SUB ---");
        check(8'd20,  8'd5,   3'b001, 8'd15);   // 20-5 = 15 (normal)
        check(8'd0,   8'd1,   3'b001, 8'd255);  // 0-1 = 255 (underflow)

        // --- AND tests ---
        $display("--- AND ---");
        check(8'hFF, 8'h0F, 3'b010, 8'h0F); // 11111111 AND 00001111 = 00001111

        // --- OR tests ---
        $display("--- OR ---");
        check(8'hF0, 8'h0F, 3'b011, 8'hFF); // 11110000 OR 00001111 = 11111111

        // --- XOR tests ---
        $display("--- XOR ---");
        check(8'hAA, 8'hAA, 3'b100, 8'h00); // same XOR same = 0 (zero flag!)

        // --- SHIFT tests ---
        $display("--- SHIFTS ---");
        check(8'b00000001, 8'h00, 3'b101, 8'b00000010); // shift left: 1 ? 2
        check(8'b10000000, 8'h00, 3'b110, 8'b01000000); // shift right: 128 ? 64

        $display("========== ALU TESTBENCH END ==========");
        $stop; // pause simulation (normal ? just click OK)
    end

endmodule
