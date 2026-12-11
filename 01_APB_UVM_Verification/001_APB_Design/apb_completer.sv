module apb_completer(
    input  logic        PCLK,
    input  logic        PRESETn,

    // APB inputs from master
    input  logic        PSEL,
    input  logic        PENABLE,
    input  logic        PWRITE,
    input  logic [31:0] PADDR,
    input  logic [31:0] PWDATA,

    // APB outputs to master
    output logic [31:0] PRDATA,
    output logic        PREADY,
    output logic        PSLVERR
);

    // FSM states
    localparam IDLE   = 2'b00,
               SETUP  = 2'b01,
               ACCESS = 2'b10;

    logic [1:0] present_state, next_state;
    logic [31:0] reg_data;

    // 1. State register
    always_ff @(posedge PCLK or negedge PRESETn) begin
        if (!PRESETn)
            present_state <= IDLE;
        else
            present_state <= next_state;
    end

    always_comb begin
        next_state = IDLE;

        case (present_state)

            IDLE: begin
                if (PSEL)
                    next_state = SETUP;
                else
                    next_state = IDLE;
            end

            SETUP: begin
                if (PSEL && PENABLE)
                    next_state = ACCESS;
                else if (PSEL && !PENABLE)
                    next_state = SETUP;
                else
                    next_state = IDLE;
            end

            ACCESS: begin
                if (!PREADY)
                    next_state = ACCESS;
                else if (PREADY && PSEL && !PENABLE)
                    next_state = SETUP;
                else if (PREADY && PSEL && PENABLE)
                    next_state = ACCESS;
                else
                    next_state = IDLE;
            end

            default: next_state = IDLE;

        endcase
    end

    // 3. APB response signals
    always_comb begin
        PREADY  = 1'b1;  // Zero-wait-state slave
        PSLVERR = 1'b0;  // No errors in this basic version
        PRDATA  = reg_data;
    end

    // 4. Register write logic
   always_ff @(posedge PCLK or negedge PRESETn) begin
    if (!PRESETn)
        reg_data <= 32'b0;
    else begin
        $display(
            "SLAVE CHECK: time=%0t state=%b PSEL=%b PENABLE=%b PREADY=%b PWRITE=%b PWDATA=%h",
            $time, present_state, PSEL, PENABLE,
            PREADY, PWRITE, PWDATA
        );

        if (PSEL && PENABLE && PREADY && PWRITE) begin
            reg_data <= PWDATA;
            $display("VALID WRITE: data=%h", PWDATA);
        end
    end
end

endmodule
