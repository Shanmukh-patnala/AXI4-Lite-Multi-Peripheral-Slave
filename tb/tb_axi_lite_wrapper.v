`timescale 1ns/1ps

`include "axi_pkg.vh"

module tb_axi_lite_wrapper;
  
axi_lite_wrapper dut (
    .clk(clk),
    .resetn(resetn),

    .AWADDR(AWADDR),
    .AWVALID(AWVALID),
    .AWREADY(AWREADY),

    .WDATA(WDATA),
    .WSTRB(WSTRB),
    .WVALID(WVALID),
    .WREADY(WREADY),

    .BRESP(BRESP),
    .BVALID(BVALID),
    .BREADY(BREADY),

    .ARADDR(ARADDR),
    .ARVALID(ARVALID),
    .ARREADY(ARREADY),

    .RDATA(RDATA),
    .RRESP(RRESP),
    .RVALID(RVALID),
    .RREADY(RREADY)
);  
  
//////////////////////////////////////////////////////////////
// Reset Generation
//////////////////////////////////////////////////////////////

initial
begin

    clk = 0;
    resetn = 0;

    AWADDR  = 0;
    AWVALID = 0;

    WDATA   = 0;
    WSTRB   = 4'hF;
    WVALID  = 0;

    BREADY  = 0;

    ARADDR  = 0;
    ARVALID = 0;

    RREADY  = 0;

    #30;

    resetn = 1;

end  

//////////////////////////////////////////////////////////////
// Clock & Reset
//////////////////////////////////////////////////////////////

reg clk;
reg resetn;

always #5 clk = ~clk;

//////////////////////////////////////////////////////////////
// AXI Write Address Channel
//////////////////////////////////////////////////////////////

reg  [`ADDR_WIDTH-1:0] AWADDR;
reg                    AWVALID;
wire                   AWREADY;

//////////////////////////////////////////////////////////////
// AXI Write Data Channel
//////////////////////////////////////////////////////////////

reg  [`DATA_WIDTH-1:0] WDATA;
reg  [`STRB_WIDTH-1:0] WSTRB;
reg                    WVALID;
wire                   WREADY;

//////////////////////////////////////////////////////////////
// AXI Write Response Channel
//////////////////////////////////////////////////////////////

wire [1:0] BRESP;
wire       BVALID;
reg        BREADY;

//////////////////////////////////////////////////////////////
// AXI Read Address Channel
//////////////////////////////////////////////////////////////

reg  [`ADDR_WIDTH-1:0] ARADDR;
reg                    ARVALID;
wire                   ARREADY;

//////////////////////////////////////////////////////////////
// AXI Read Data Channel
//////////////////////////////////////////////////////////////

wire [`DATA_WIDTH-1:0] RDATA;
wire [1:0]             RRESP;
wire                   RVALID;
reg                    RREADY;

//////////////////////////////////////////////////////////////
// AXI Write Task
//////////////////////////////////////////////////////////////

task axi_write;

input [`ADDR_WIDTH-1:0] addr;
input [`DATA_WIDTH-1:0] data;

begin

    //----------------------------------------------------------
    // Write Address & Data
    //----------------------------------------------------------

    @(posedge clk);

    AWADDR  <= addr;
    AWVALID <= 1'b1;

    WDATA   <= data;
    WSTRB   <= 4'hF;
    WVALID  <= 1'b1;

    //----------------------------------------------------------
    // Wait for Handshake
   //----------------------------------------------------------
// Wait for Address Handshake
//----------------------------------------------------------

wait(AWVALID && AWREADY);

@(posedge clk);
AWVALID <= 1'b0;

//----------------------------------------------------------
// Wait for Data Handshake
//----------------------------------------------------------

wait(WVALID && WREADY);

@(posedge clk);
WVALID <= 1'b0;
  
    wait(BVALID);

    BREADY <= 1'b1;

    @(posedge clk);

    BREADY <= 1'b0;

    $display("[%0t] WRITE : ADDR=%h DATA=%h",
             $time, addr, data);

end

endtask
 
//////////////////////////////////////////////////////////////
// AXI Read Task
//////////////////////////////////////////////////////////////

task axi_read;

input  [`ADDR_WIDTH-1:0] addr;
output [`DATA_WIDTH-1:0] data;

begin

    //----------------------------------------------------------
    // Send Read Address
    //----------------------------------------------------------

    @(posedge clk);

    ARADDR  <= addr;
    ARVALID <= 1'b1;

    //----------------------------------------------------------
    // Wait Address Handshake
    //----------------------------------------------------------

    wait(ARREADY);

    @(posedge clk);

    ARVALID <= 1'b0;

    //----------------------------------------------------------
    // Wait Read Response
    //----------------------------------------------------------

    wait(RVALID);

    data = RDATA;

    RREADY <= 1'b1;

    @(posedge clk);

    RREADY <= 1'b0;

    $display("[%0t] READ  : ADDR=%h DATA=%h",
             $time, addr, data);

end

endtask
  
//////////////////////////////////////////////////////////////
// Test Variables
//////////////////////////////////////////////////////////////

reg [`DATA_WIDTH-1:0] read_back;

integer pass_count;
integer fail_count;
  
//////////////////////////////////////////////////////////////
// Test Sequence
//////////////////////////////////////////////////////////////

initial
begin

    pass_count = 0;
    fail_count = 0;

    //----------------------------------------------------------
    // Wait for Reset
    //----------------------------------------------------------

    wait(resetn);

    #20;

    $display("================================================");
    $display("      AXI4-LITE WRAPPER TEST STARTED");
    $display("================================================");

    ////////////////////////////////////////////////////////////
    // TEST 1 : RAM
    ////////////////////////////////////////////////////////////

    $display("\nTEST-1 : RAM");

    axi_write(32'h0000_0000,32'h12345678);

    axi_read(32'h0000_0000,read_back);

    if(read_back == 32'h12345678)
    begin
        $display("RAM PASS");
        pass_count = pass_count + 1;
    end
    else
    begin
        $display("RAM FAIL");
        fail_count = fail_count + 1;
    end;

    ////////////////////////////////////////////////////////////
    // TEST 2 : GPIO
    ////////////////////////////////////////////////////////////

    $display("\nTEST-2 : GPIO");

    axi_write(32'h0000_1000,32'hAAAAAAAA);

    axi_read(32'h0000_1000,read_back);

    if(read_back == 32'hAAAAAAAA)
    begin
        $display("GPIO PASS");
        pass_count = pass_count + 1;
    end
    else
    begin
        $display("GPIO FAIL");
        fail_count = fail_count + 1;
    end;

    ////////////////////////////////////////////////////////////
    // TEST 3 : TIMER
    ////////////////////////////////////////////////////////////

    $display("\nTEST-3 : TIMER");

    axi_write(32'h00002004,32'h55555555);
    axi_read (32'h00002004,read_back);

    if(read_back == 32'h55555555)
    begin
        $display("TIMER PASS");
        pass_count = pass_count + 1;
    end
    else
    begin
        $display("TIMER FAIL");
        fail_count = fail_count + 1;
    end;

    ////////////////////////////////////////////////////////////
    // TEST 4 : UART
    ////////////////////////////////////////////////////////////

    $display("\nTEST-4 : UART");

    axi_write(32'h0000_3000,32'hCAFEBABE);

    axi_read(32'h0000_3000,read_back);

    if(read_back == 32'hCAFEBABE)
    begin
        $display("UART PASS");
        pass_count = pass_count + 1;
    end
    else
    begin
        $display("UART FAIL");
        fail_count = fail_count + 1;
    end;

    ////////////////////////////////////////////////////////////
    // SUMMARY
    ////////////////////////////////////////////////////////////

    $display("\n========================================");
    $display("         TEST SUMMARY");
    $display("========================================");
    $display("PASS : %0d",pass_count);
    $display("FAIL : %0d",fail_count);
    $display("========================================");

    #50;

    $finish;

end
  
//////////////////////////////////////////////////////////////
// Wave Dump
//////////////////////////////////////////////////////////////

initial
begin
    $dumpfile("axi_lite_wrapper.vcd");
    $dumpvars(0,tb_axi_lite_wrapper);
end
  
initial
begin
    #5000;
    $display("TIMEOUT");
    $finish;
end
  
initial
begin
    clk = 0;
    resetn = 0;

    AWADDR  = 0;
    AWVALID = 0;

    WDATA   = 0;
    WSTRB   = 4'hF;
    WVALID  = 0;

    BREADY  = 0;

    ARADDR  = 0;
    ARVALID = 0;

    RREADY  = 0;

    #30;

    resetn = 1;
end
  
endmodule

