module apb_requester(
    input  logic        CLK,
    input  logic        PRESETn,
    input  logic        transfer,
  
    input  logic [31:0] req_addr,
    input  logic        req_write,
    input  logic [31:0] req_wdata,

    output logic        PSEL,
    output logic        PWRITE,
    output logic        PENABLE,
    output logic [31:0] PADDR,
    output logic [31:0] PWDATA,

    input  logic [31:0] PRDATA,
    input  logic        PREADY,
    input  logic        PSLVERR,
     
    output logic done,
    output logic [31:0] read_data,
    output logic error
);

    localparam IDLE   = 2'b00,
               SETUP  = 2'b01,
               ACCESS = 2'b10;

    logic [1:0] present_state, next_state;

 
     // Sequential state register
always @(posedge CLK or negedge PRESETn) begin
    if (!PRESETn)
        present_state <= IDLE;
    else
        present_state <= next_state;
end

// Request capture
always @(posedge CLK or negedge PRESETn) begin
    if (!PRESETn) begin
        PADDR  <= 32'b0;
        PWRITE <= 1'b0;
        PWDATA <= 32'b0;
          
    end
    else if (present_state == IDLE && transfer) begin
        PADDR  <= req_addr;
        PWRITE <= req_write;
        PWDATA <= req_wdata;
    end
    
end
    // Next-state logic
    always @(*) begin
        next_state = IDLE;

        case (present_state)
            IDLE: begin
                if (transfer)
                    next_state = SETUP;
                else
                    next_state = IDLE;
            end

            SETUP: begin
                next_state = ACCESS;
            end

            ACCESS: begin
                if (!PREADY)
                    next_state = ACCESS;
                else
                    next_state = IDLE;
            end

            default: next_state = IDLE;
        endcase
    end
  
    // APB output logic
    always @(*) begin

        // Default values
        PSEL    = 1'b0;
        PENABLE = 1'b0;

        case (present_state)

            IDLE: begin
                PSEL    = 1'b0;
                PENABLE = 1'b0;
            end

            SETUP: begin
                PSEL    = 1'b1;
                PENABLE = 1'b0;
            end

            ACCESS: begin
                PSEL    = 1'b1;
                PENABLE = 1'b1;
            end

            default: begin
                PSEL    = 1'b0;
                PENABLE = 1'b0;
            end

        endcase
    end
  
always_comb begin
    done = PSEL && PENABLE && PREADY;
end
  
  // Response capture
always @(posedge CLK or negedge PRESETn) begin
    if (!PRESETn) begin
        read_data <= 32'b0;
        error     <= 1'b0;
    end
    else if (done) begin
        read_data <= PRDATA;
        error     <= PSLVERR;
    end
end
  

endmodule
