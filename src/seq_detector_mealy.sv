`timescale 1ns / 1ps
// File: seq_detector_mealy.sv  (module name = student name, per assignment rules)
module MahmutEren_Kepez (
    input  logic clk,
    input  logic rst,    // active-low asynchronous reset (negative edge reset)
    input  logic X,      // serial input bit
    output logic Z       // output: 1 when there are 3 or more consecutive zeros ending now
);

    // 2-bit state encoding
    typedef enum logic [1:0] {
        S0 = 2'b00,
        S1 = 2'b01,
        S2 = 2'b10,
        S3 = 2'b11
    } state_t;

    state_t state, next_state;

    // Combinational next-state & output logic (Mealy: output may depend on state and input)
    always_comb begin
        next_state = state;
        Z = 1'b0;
        case (state)
            S0: begin
                if (X == 1'b0) next_state = S1;
                else           next_state = S0;
                // Z remains 0
            end

            S1: begin
                if (X == 1'b0) next_state = S2;
                else           next_state = S0;
                // Z remains 0
            end

            S2: begin
                if (X == 1'b0) begin
                    next_state = S3;
                    Z = 1'b1; // third zero -> output 1 (Mealy)
                end else begin
                    next_state = S0;
                    Z = 1'b0;
                end
            end

            S3: begin
                if (X == 1'b0) begin
                    next_state = S3;
                    Z = 1'b1; // still >=3 zeros
                end else begin
                    next_state = S0;
                    Z = 1'b0;
                end
            end

            default: begin
                next_state = S0;
                Z = 1'b0;
            end
        endcase
    end

    // Sequential block: positive-edge clock, asynchronous negative-edge reset
    always_ff @(posedge clk or negedge rst) begin
        if (!rst) begin
            state <= S0; // reset at negative edge
        end else begin
            state <= next_state;
        end
    end

endmodule