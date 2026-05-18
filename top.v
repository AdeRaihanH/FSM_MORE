module top(
    input CLK100MHZ,
    input BTNC,
    input [0:0] SW,
    output [6:0] SEG,
    output [3:0] AN,
    output LED
);

    // =========================
    // CLOCK DIVIDER FSM (~5Hz)
    // =========================
    reg [24:0] counter = 0;
    reg slow_clk = 0;

    always @(posedge CLK100MHZ) begin
        counter <= counter + 1;
        if (counter == 10_000_000) begin
            counter <= 0;
            slow_clk <= ~slow_clk;
        end
    end

    // =========================
    // FSM MOORE
    // =========================
    wire y;
    wire [1:0] state;

    fsm_moore_parking fsm (
        .clk(slow_clk),
        .rst(BTNC),
        .w(SW[0]),
        .y(y),
        .state(state)
    );

    assign LED = y;

    // =========================
    // STATE → DIGIT
    // =========================
    reg [3:0] digit;

    always @(*) begin
        case(state)
            2'b00: digit = 4'd0;
            2'b01: digit = 4'd1;
            2'b10: digit = 4'd2;
            2'b11: digit = 4'd3;
            default: digit = 4'd0;
        endcase
    end

    // =========================
    // SCAN CLOCK (STABIL)
    // =========================
    reg [15:0] scan_counter = 0;
    reg [1:0] scan = 0;

    always @(posedge CLK100MHZ) begin
        scan_counter <= scan_counter + 1;
        if (scan_counter == 5000) begin
            scan_counter <= 0;
            scan <= scan + 1;
        end
    end

    // =========================
    // ANODE CONTROL (ACTIVE LOW)
    // =========================
    reg [3:0] an_reg;

    always @(*) begin
        case(scan)
            2'b00: an_reg = 4'b1110;
            2'b01: an_reg = 4'b1101;
            2'b10: an_reg = 4'b1011;
            2'b11: an_reg = 4'b0111;
        endcase
    end

    // =========================
    // 7 SEGMENT
    // =========================
    wire [6:0] seg_wire;

    seven_segment sseg (
        .digit(digit),
        .seg(seg_wire)
    );

    // 🔥 kalau kebalik, tinggal ganti ke ~seg_wire
    assign SEG = seg_wire;
    assign AN  = an_reg;

endmodule
