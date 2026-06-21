# Smart Home Automation Controller on FPGA

## Project Overview

This project implements a Smart Home Automation Controller using Verilog HDL. The system automatically controls home appliances based on sensor inputs such as motion, light intensity, temperature, and door status.

The controller provides:

* Automatic lighting control
* Temperature-based fan and AC control
* Security alarm system
* Manual override mode
* Energy-saving mode

The project is designed for FPGA implementation and simulation-based verification.

---

## Features

* Motion-based lighting control
* Temperature-controlled fan and AC
* Door intrusion alarm
* Manual appliance control
* Energy-saving operation
* RTL design in Verilog
* Testbench verification
* GTKWave waveform analysis

---

## System Architecture

```text
Sensors / Switches
        │
        ▼
Smart Home Controller
        │
        ▼
Control Logic
        │
        ▼
Appliance Outputs
(Light, Fan, AC, Alarm)
```

---

## Input Signals

| Signal          | Description         |
| --------------- | ------------------- |
| clk             | System clock        |
| rst             | System reset        |
| motion          | Motion sensor       |
| light_low       | Low light detection |
| temp_high       | High temperature    |
| door_open       | Door sensor         |
| security_mode   | Security enable     |
| manual_override | Manual mode         |

---

## Output Signals

| Signal      | Description        |
| ----------- | ------------------ |
| light_ctrl  | Light control      |
| fan_ctrl    | Fan control        |
| ac_ctrl     | AC control         |
| alarm       | Security alarm     |
| energy_save | Energy-saving mode |

---

## Control Logic

* Motion detected and room dark → Light ON
* High temperature → Fan ON and AC ON
* Door open in security mode → Alarm ON
* Manual override → User controls outputs
* No motion → Energy-saving mode

---

## Project Structure

```text
Smart-Home-Automation-FPGA/

├── rtl/
├── tb/
├── simulation/
├── waveforms/
├── reports/
├── images/
├── README.md
└── .gitignore
```

---

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* Visual Studio Code

---

## Simulation Commands

Compile:

```bash
iverilog -o simulation/home rtl/smart_home_controller.v tb/smart_home_controller_tb.v
```

Run:

```bash
vvp simulation/home
```

Open waveform:

```bash
gtkwave simulation/home.vcd
```

---

## Verification Results

| Test Case          | Result |
| ------------------ | ------ |
| Auto Light Control | PASS   |
| Fan Control        | PASS   |
| AC Control         | PASS   |
| Security Alarm     | PASS   |
| Manual Override    | PASS   |
| Energy Saving      | PASS   |

---

## Future Improvements

* PWM fan speed control
* PWM light dimming
* UART communication
* ESP32 integration
* Home Assistant support
* MQTT communication
* Scheduling and scene control

---

## Applications

* Smart homes
* Building automation
* Security systems
* Energy management
* IoT-based automation

---


