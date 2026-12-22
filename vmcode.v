module project(input clk, input [2:0] snack, input [2:0] qty, input pay, output reg motor);
reg [3:0] state;
integer delay_count;
integer snack_price;
integer total_amount;
integer chips=5, choco=6, biscuit=4, juice=3, cake=2, noodles=3, sandwich=2;
initial begin
    state = 1;
    delay_count = 0;
    motor = 0;
    snack_price = 0;
    total_amount = 0;
end
always @(posedge clk)
begin
    delay_count = delay_count + 1;
    if(state == 1)
    begin
        $display("Power ON");
        if(delay_count == 100)
        begin
            state = state + 1;
            delay_count = 0;
        end
    end
    if(state == 2)
    begin
        $display("Snacks Menu");
        $display("1 Chips Rs10 qty5");
        $display("2 Choco Rs20 qty6");
        $display("3 Biscuit Rs15 qty4");
        $display("4 Juice Rs30 qty3");
        $display("5 Cake Rs25 qty2");
        $display("6 Noodles Rs40 qty3");
        $display("7 Sandwich Rs35 qty2");
        if(delay_count == 100)
        begin
            state = state + 1;
            delay_count = 0;
        end
    end
    if(state == 3)
    begin
        if(snack == 3'b001) begin snack_price = 10; $display("Chips Qty=%d",chips); end
        if(snack == 3'b010) begin snack_price = 20; $display("Choco Qty=%d",choco); end
        if(snack == 3'b011) begin snack_price = 15; $display("Biscuit Qty=%d",biscuit); end
        if(snack == 3'b100) begin snack_price = 30; $display("Juice Qty=%d",juice); end
        if(snack == 3'b101) begin snack_price = 25; $display("Cake Qty=%d",cake); end
        if(snack == 3'b110) begin snack_price = 40; $display("Noodles Qty=%d",noodles); end
        if(snack == 3'b111) begin snack_price = 35; $display("Sandwich Qty=%d",sandwich); end
        if(delay_count == 100)
        begin
            state = state + 1;
            delay_count = 0;
        end
    end
    if(state == 4)
    begin
        $display("Quantity = %d", qty);
        total_amount = snack_price * qty;
        $display("Pay Amount Rs = %d", total_amount);
        if(delay_count == 100)
        begin
            state = state + 1;
            delay_count = 0;
        end
    end
    if(state == 5)
    begin
        if(pay == 1)
        begin
            $display("Payment Successful");
            state = state + 1;
            delay_count = 0;
        end
    end
    if(state == 6)
    begin
        $display("Dispensing...");
        motor = 1;
        if(delay_count == 100)
        begin
            state = state + 1;
            delay_count = 0;
        end
    end
    if(state == 7)
    begin
        $display("Take Snack. Thank you.");
        motor = 0;
    end
end
endmodule
