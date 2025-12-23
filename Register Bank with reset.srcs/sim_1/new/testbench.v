`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.12.2025 19:54:37
// Design Name: 
// Module Name: testbench
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module testbench();

    reg clk,reset,write;
    reg [4:0] sr1,sr2,dr;
    reg [31:0] wdata;
    wire [31:0] rdata1,rdata2;
    integer k;
    
    regbank dut (rdata1,rdata2,sr1,sr2,dr,wdata,write,reset,clk);
    
    initial 
        clk=1'b0;
    
    always #5 clk=~clk;
    
    initial 
    begin
        #1 reset=1'b1; write=1'b0;
        #5 reset=1'b0; 
    end
    
    initial 
    begin
        #7 
        for(k=0;k<32;k=k+1) begin
            dr=k; wdata=k*10; write=1'b1;
            #10 write=1'b0;
        end
        
        #20
        for(k=0;k<32;k=k+2)begin
            sr1=k; sr2=k+1;
            #5
            $display("reg[%2d] = %d, reg[%2d] = %d",sr1,rdata1,sr2,rdata2); 
        end
        
        #2000 $finish;            
    end
endmodule
