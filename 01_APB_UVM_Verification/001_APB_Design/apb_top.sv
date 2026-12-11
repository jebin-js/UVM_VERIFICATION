`include "apb_requester.sv"
`include "apb_completer.sv"

module apb_top (
    input  logic        CLK,
    input  logic        PRESETn,
    input  logic        transfer,

    input  logic [31:0] req_addr,
    input  logic        req_write,
    input  logic [31:0] req_wdata,

    output logic        done,
    output logic [31:0] read_data,
    output logic        error,
    output logic        PSEL,
output logic        PENABLE,
output logic        PWRITE,
output logic [31:0] PADDR,
output logic [31:0] PWDATA,
output logic [31:0] PRDATA,
output logic        PREADY,
output logic        PSLVERR
);


    // APB master instance
    apb_requester master(
        .CLK       (CLK),
        .PRESETn   (PRESETn),
        .transfer  (transfer),

        .req_addr  (req_addr),
        .req_write (req_write),
        .req_wdata (req_wdata),

        .PSEL      (PSEL),
        .PENABLE   (PENABLE),
        .PWRITE    (PWRITE),
        .PADDR     (PADDR),
        .PWDATA    (PWDATA),

        .PRDATA    (PRDATA),
        .PREADY    (PREADY),
        .PSLVERR   (PSLVERR),

        .done      (done),
        .read_data (read_data),
        .error     (error)
    );

    // APB slave instance
    apb_completer slave(
        .PCLK      (CLK),
        .PRESETn   (PRESETn),

        .PSEL      (PSEL),
        .PENABLE   (PENABLE),
        .PWRITE    (PWRITE),
        .PADDR     (PADDR),
        .PWDATA    (PWDATA),

        .PRDATA    (PRDATA),
        .PREADY    (PREADY),
        .PSLVERR   (PSLVERR)
    );

endmodule
