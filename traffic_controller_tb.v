module traffic_controller_tb();

reg clk;
reg rst;

reg emergency_A;
reg emergency_B;

wire [2:0] roadA;
wire [2:0] roadB;

traffic_controller DUT(

    .clk(clk),
    .rst(rst),

    .emergency_A(emergency_A),
    .emergency_B(emergency_B),

    .roadA(roadA),
    .roadB(roadB)

);

always #5 clk = ~clk;

initial
begin

    clk = 0;
    rst = 1;

    emergency_A = 0;
    emergency_B = 0;

    #20;
    rst = 0;

    #100;

    emergency_A = 1;

    #50;

    emergency_A = 0;

    #100;

    emergency_B = 1;

    #50;

    emergency_B = 0;

    #200;

    $finish;

end

endmodule
