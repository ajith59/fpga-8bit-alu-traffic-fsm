// =============================================
// Traffic Light FSM (Finite State Machine)
// Simulates a traffic light with 4 states:
// RED ? RED+YELLOW ? GREEN ? YELLOW ? (repeat)
// Each state lasts a set number of clock cycles
// =============================================

module traffic_fsm (
    input        clk,    // clock signal (heartbeat of the circuit)
    input        reset,  // reset signal (goes back to RED when high)
    output reg   red,    // red light output (1=ON, 0=OFF)
    output reg   yellow, // yellow light output
    output reg   green   // green light output
);

    // State names ? easier to read than 00, 01, 10, 11
    parameter S_RED    = 2'b00; // State 0: RED
    parameter S_REDYEL = 2'b01; // State 1: RED + YELLOW (warning: about to go green)
    parameter S_GREEN  = 2'b10; // State 2: GREEN
    parameter S_YELLOW = 2'b11; // State 3: YELLOW (warning: about to go red)

    // How many clock cycles each light stays ON
    // Change these numbers to change timing
    parameter RED_TIME    = 4'd6; // red stays on for 6 clock cycles
    parameter REDYEL_TIME = 4'd2; // red+yellow stays for 2 cycles
    parameter GREEN_TIME  = 4'd5; // green stays for 5 cycles
    parameter YEL_TIME    = 4'd3; // yellow stays for 3 cycles

    reg [1:0] state;      // current state (2 bits = 4 possible states)
    reg [1:0] next_state; // next state to go to
    reg [3:0] timer;      // countdown timer (counts down to 0)

    // ?? STATE REGISTER ??
    // This block runs on every rising clock edge
    // It updates the state when timer reaches 0
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= S_RED;  // go back to RED on reset
            timer <= RED_TIME; // reload timer
        end
        else if (timer == 0) begin
            state <= next_state; // move to next state
            // reload timer based on NEXT state
            case (next_state)
                S_RED:    timer <= RED_TIME;
                S_REDYEL: timer <= REDYEL_TIME;
                S_GREEN:  timer <= GREEN_TIME;
                S_YELLOW: timer <= YEL_TIME;
                default:  timer <= RED_TIME;
            endcase
        end
        else begin
            timer <= timer - 1; // count down every clock cycle
        end
    end

    // ?? NEXT STATE LOGIC ??
    // Decides where to go after current state
    // Simple round robin: RED?REDYEL?GREEN?YELLOW?RED...
    always @(*) begin
        case (state)
            S_RED:    next_state = S_REDYEL;
            S_REDYEL: next_state = S_GREEN;
            S_GREEN:  next_state = S_YELLOW;
            S_YELLOW: next_state = S_RED;
            default:  next_state = S_RED;
        endcase
    end

    // ?? OUTPUT LOGIC ??
    // Turns lights ON or OFF based on current state
    // This is a Moore machine (outputs depend only on state)
    always @(*) begin
        // turn all lights off first
        red    = 0;
        yellow = 0;
        green  = 0;

        // then turn on the correct lights
        case (state)
            S_RED:    red = 1;                  // only red ON
            S_REDYEL: begin red = 1; yellow = 1; end // red AND yellow ON
            S_GREEN:  green = 1;                // only green ON
            S_YELLOW: yellow = 1;               // only yellow ON
        endcase
    end

endmodule
