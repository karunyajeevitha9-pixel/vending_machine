`timescale 1ns/1ps
module project_tb;
reg clk;
reg [2:0] snack;
reg [2:0] qty;
reg pay;
wire motor;
project v1(clk, snack, qty, pay, motor);
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end
initial begin
    $display("----- VENDING MACHINE SIMULATION START -----");
    snack = 3'b000;
    qty = 3'b000;
    pay = 0;
    #200;
    snack = 3'b001;
    $display("User Selected: Chips");
    #200;
    qty = 3'b010;
    $display("Quantity Entered: 2");
    #200;
    pay = 1;
    $display("Payment Done");
    #200;
    pay = 0;
    #300;
    $display("----- SIMULATION END -----");
    $stop;
end
endmodule

