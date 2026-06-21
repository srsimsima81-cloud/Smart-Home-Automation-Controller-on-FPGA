`timescale 1ns/1ps

module smart_home_controller_tb;

reg clk;
reg rst;

reg motion;
reg light_low;
reg temp_high;
reg door_open;

reg security_mode;

reg manual_override;
reg manual_light;
reg manual_fan;
reg manual_ac;

wire light_ctrl;
wire fan_ctrl;
wire ac_ctrl;
wire alarm;
wire energy_save;

smart_home_controller uut(
    .clk(clk),
    .rst(rst),
    .motion(motion),
    .light_low(light_low),
    .temp_high(temp_high),
    .door_open(door_open),
    .security_mode(security_mode),
    .manual_override(manual_override),
    .manual_light(manual_light),
    .manual_fan(manual_fan),
    .manual_ac(manual_ac),
    .light_ctrl(light_ctrl),
    .fan_ctrl(fan_ctrl),
    .ac_ctrl(ac_ctrl),
    .alarm(alarm),
    .energy_save(energy_save)
);

always #5 clk = ~clk;

initial
begin
    $dumpfile("simulation/home.vcd");
    $dumpvars(0, smart_home_controller_tb);

    clk = 0;
    rst = 1;

    motion = 0;
    light_low = 0;
    temp_high = 0;
    door_open = 0;

    security_mode = 0;

    manual_override = 0;
    manual_light = 0;
    manual_fan = 0;
    manual_ac = 0;

    #20 rst = 0;

    // Auto Light
    motion = 1;
    light_low = 1;
    #20;

    // Temperature
    temp_high = 1;
    #20;

    // Security Alarm
    security_mode = 1;
    door_open = 1;
    #20;

    // Manual Override
    manual_override = 1;
    manual_light = 1;
    manual_fan = 1;
    manual_ac = 0;
    #20;

    // Energy Save
    manual_override = 0;
    motion = 0;
    #20;

    $finish;
end

endmodule