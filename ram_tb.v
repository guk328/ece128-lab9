`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Madeline and Guranaad
//////////////////////////////////////////////////////////////////////////////////


module ram_tb();
    parameter DATA_W = 8;
    parameter SIZE = 8;
    parameter ADDR_W = 3;

    reg i_clk, i_rst, i_write_en;
    reg [ADDR_W-1:0] i_addr;
    reg [DATA_W-1:0] i_write_data;
    reg save_to_file;
    wire [DATA_W-1:0] o_read_data;
    
    ram DUT(.i_clk(i_clk), .i_rst(i_rst), .i_write_en(i_write_en), .save_to_file(save_to_file), .i_addr(i_addr), .i_write_data(i_write_data), .o_read_data(o_read_data));
    
    always #15 i_clk = ~i_clk;
    initial 
        begin
            i_clk = 1'b0; i_rst = 1'b1; i_write_en = 1'b0; save_to_file = 1'b0; i_addr = 3'b000; i_write_data = 8'd0; #30;
            i_rst = 1'b0; #30;
            
            i_write_en = 1'b1; i_addr = 3'b000; i_write_data = 8'd1; #30;
            i_write_en = 1'b1; i_addr = 3'b001; i_write_data = 8'd2; #30;
            i_write_en = 1'b1; i_addr = 3'b010; i_write_data = 8'd3; #30;
            
            i_write_en = 1'b0; i_addr = 3'b000; #30;
            i_write_en = 1'b0; i_addr = 3'b001; #30;
            i_write_en = 1'b0; i_addr = 3'b010; #30;
            
            i_write_en = 1'b1; i_addr = 3'b011; i_write_data = 8'd14; #30; //populate rest of memory
            i_write_en = 1'b1; i_addr = 3'b100; i_write_data = 8'd15; #30;
            i_write_en = 1'b1; i_addr = 3'b101; i_write_data = 8'd16; #30;
            i_write_en = 1'b1; i_addr = 3'b110; i_write_data = 8'd17; #30;
            i_write_en = 1'b1; i_addr = 3'b111; i_write_data = 8'd18; #30;
            
            i_write_en = 1'b1; i_addr = 3'b001; i_write_data = 8'd0; #30;
            
            i_write_en = 1'b0; i_addr = 3'b001; #30;
            
            save_to_file = 1'b1; #30;
        end
    
    initial begin
        $dumpfile("dump.vcd"); //record waveform
        $dumpvars(1); //display signals in tb
    end
    
endmodule


