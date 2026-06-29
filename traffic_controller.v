module traffic_controller(

    input clk,
    input rst,

    input emergency_A,
    input emergency_B,

    output reg [2:0] roadA,
    output reg [2:0] roadB

);

parameter RED    = 3'b100;
parameter YELLOW = 3'b010;
parameter GREEN  = 3'b001;

parameter S0 = 2'b00;
parameter S1 = 2'b01;
parameter S2 = 2'b10;
parameter S3 = 2'b11;

reg [1:0] state;
reg [3:0] timer;

always @(posedge clk or posedge rst)
begin

    if(rst)
    begin
        state <= S0;
        timer <= 0;
    end

    else
    begin

        if(emergency_A || emergency_B)
        begin
            state <= state;
        end

        else
        begin

            if(timer == 9)
            begin

                timer <= 0;

                case(state)

                    S0: state <= S1;
                    S1: state <= S2;
                    S2: state <= S3;
                    S3: state <= S0;

                endcase

            end

            else
                timer <= timer + 1;

        end

    end

end

always @(*)
begin

    if(emergency_A)
    begin

        roadA = GREEN;
        roadB = RED;

    end

    else if(emergency_B)
    begin

        roadA = RED;
        roadB = GREEN;

    end

    else
    begin

        case(state)

        S0:
        begin
            roadA = GREEN;
            roadB = RED;
        end

        S1:
        begin
            roadA = YELLOW;
            roadB = RED;
        end

        S2:
        begin
            roadA = RED;
            roadB = GREEN;
        end

        S3:
        begin
            roadA = RED;
            roadB = YELLOW;
        end

        default:
        begin
            roadA = RED;
            roadB = RED;
        end

        endcase

    end

end

endmodule
