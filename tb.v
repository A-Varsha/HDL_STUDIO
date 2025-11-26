// Enter testbench code here
module half_tb();
reg a,b;
wire sum,carry;

half_adder dut (.a(a),.b(b),.sum(sum),.carry(carry));

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0,half_tb);
    #50;
    $finish;
end

initial begin
    a=0;b=1;#10;
    $display("sum=%0b carry=%0b",sum,carry);
    a=0;b=0;#10;
    $display("sum=%0b carry=%0b",sum,carry);
    a=1;b=0;#10;
    $display("sum=%0b carry=%0b",sum,carry);
    a=1;b=1;#10;
    $display("sum=%0b carry=%0b",sum,carry);
end

endmodule