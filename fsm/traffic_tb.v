// =============================================
// Traffic Light FSM Testbench
// Runs the traffic light simulation
// Prints which lights are ON at every clock tick
// =============================================

`timescale 1ns/1ps // time unit = 1ns

module traffic_tb;

    // Declare signals we control
    reg clk;   // we generate the clock
    reg reset; // we control reset

    // Signals the FSM drives
    wire red;
    wire yellow;
    wire green;

    // Connect testbench to FSM module
    traffic_fsm uut (
        .clk(clk),
        .reset(reset),
        .red(red),
        .yellow(yellow),
        .green(green)
    );

    // Generate clock: flips every 5ns = 10ns period = 100MHz clock
    // This runs forever in the background
    always #5 clk = ~clk;

    // Helper task: prints which lights are currently ON
    task show_lights;
        begin
            $write("T=%4t ns | ", $time);
            if (red    == 1) $write("RED ");
            if (yellow == 1) $write("YELLOW ");
            if (green  == 1) $write("GREEN ");
            $display(""); // new line
        end
    endtask

    // Main test sequence
    initial begin
        $display("===== TRAFFIC LIGHT SIMULATION START =====");

        // Step 1: initialise
        clk   = 0;
        reset = 1; // hold reset HIGH to force RED state

        // Step 2: wait 2 clock cycles then release reset
        #20;
        reset = 0; // release reset, FSM starts running

        // Step 3: run for 400ns (enough for multiple full cycles)
        #400;

        $display("===== SIMULATION END =====");
        $stop; // pause ? normal behaviour
    end

    // Monitor: prints light status on every rising clock edge
    always @(posedge clk) begin
        show_lights;
    end

endmodule
