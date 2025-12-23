`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.12.2025 19:36:31
// Design Name: 
// Module Name: regbank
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


module regbank(rdata1,rdata2,sr1,sr2,dr,wdata,write,reset,clk);
    input clk,reset,write;
    input [4:0] sr1,sr2,dr;
    input [31:0] wdata;
    output [31:0] rdata1,rdata2;
    reg [31:0] regfile [0:31];
    integer k;
    
    assign rdata1 = regfile[sr1];  // Reading Data
    assign rdata2 = regfile[sr2];
    
    always@(posedge clk)
    begin
        if(reset)
            for(k=0; k<32; k=k+1)
                regfile[k] <= 0;
        else 
            if(write)
                regfile[dr] <= wdata;
    end
endmodule
