module smart_home_controller(
    input clk,
    input rst,

    input motion,
    input light_low,
    input temp_high,
    input door_open,

    input security_mode,

    input manual_override,
    input manual_light,
    input manual_fan,
    input manual_ac,

    output reg light_ctrl,
    output reg fan_ctrl,
    output reg ac_ctrl,
    output reg alarm,
    output reg energy_save
);

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        light_ctrl  <= 0;
        fan_ctrl    <= 0;
        ac_ctrl     <= 0;
        alarm       <= 0;
        energy_save <= 0;
    end
    else
    begin

        alarm <= security_mode && door_open;

        if(manual_override)
        begin
            light_ctrl <= manual_light;
            fan_ctrl   <= manual_fan;
            ac_ctrl    <= manual_ac;
            energy_save <= 0;
        end
        else
        begin

            if(motion && light_low)
                light_ctrl <= 1;
            else
                light_ctrl <= 0;

            if(temp_high)
            begin
                fan_ctrl <= 1;
                ac_ctrl  <= 1;
            end
            else
            begin
                fan_ctrl <= 0;
                ac_ctrl  <= 0;
            end

            if(!motion)
                energy_save <= 1;
            else
                energy_save <= 0;
        end
    end
end

endmodule