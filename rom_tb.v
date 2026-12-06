`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Madeline and Guranaad
//////////////////////////////////////////////////////////////////////////////////


module rom_tb();
    reg [2:0] ROM_addr;
    wire [3:0] output_ROM_data;
    
    rom DUT(.ROM_addr(ROM_addr), .output_ROM_data(output_ROM_data));
    
    initial 
        begin
            $display("Address    |    Data");
            $monitor("%b    |    %b", ROM_addr, output_ROM_data);
            ROM_addr = 3'd0; #20;
            ROM_addr = 3'd1; #20;
            ROM_addr = 3'd2; #20;
            ROM_addr = 3'd3; #20;
            ROM_addr = 3'd4; #20;
            ROM_addr = 3'd5; #20;
            ROM_addr = 3'd6; #20;
            ROM_addr = 3'd7; #20;
        end
    
    initial begin
        $dumpfile("dump.vcd"); //record waveform
        $dumpvars(1); //display signals in tb
    end
    
endmodule

