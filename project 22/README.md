# SPI Master using Verilog

## 📌 Project Description

This project implements an **SPI (Serial Peripheral Interface) Master** using Verilog HDL.

SPI is a synchronous serial communication protocol commonly used for communication between a microcontroller or FPGA and peripheral devices such as sensors, memory devices, ADCs, DACs, and displays.

The SPI Master in this project transmits 8-bit data serially through the **MOSI** line and generates the required **SCLK** and **CS** signals.

## ⚙️ Features

* 8-bit SPI data transmission
* Master-side SPI controller
* Serial data transmission using MOSI
* Clock generation using SCLK
* Chip Select control
* Busy and Done status signals
* Reset functionality
* Simulation-ready testbench

## 🧠 SPI Signals

| Signal | Description         |
| ------ | ------------------- |
| `CS`   | Chip Select         |
| `SCLK` | Serial Clock        |
| `MOSI` | Master Out Slave In |
| `MISO` | Master In Slave Out |

This project focuses on **SPI Master transmission**, so `MISO` is not used.

## 🔌 Inputs and Outputs

| Signal    | Direction |  Width | Description              |
| --------- | --------- | -----: | ------------------------ |
| `clk`     | Input     |  1 bit | System clock             |
| `reset`   | Input     |  1 bit | Active-high reset        |
| `start`   | Input     |  1 bit | Starts transmission      |
| `data_in` | Input     | 8 bits | Data to transmit         |
| `sclk`    | Output    |  1 bit | SPI serial clock         |
| `mosi`    | Output    |  1 bit | Serial data output       |
| `cs`      | Output    |  1 bit | Chip Select              |
| `busy`    | Output    |  1 bit | Transmission in progress |
| `done`    | Output    |  1 bit | Transmission completed   |

## 🔄 Working Principle

1. The system is reset.
2. `CS` remains HIGH when the SPI Master is idle.
3. The user provides an 8-bit value on `data_in`.
4. A HIGH pulse on `start` begins transmission.
5. `CS` becomes LOW.
6. The MSB of `data_in` is placed on `MOSI`.
7. `SCLK` starts toggling.
8. Data is transmitted one bit at a time.
9. After all 8 bits are transmitted, `CS` returns HIGH.
10. `done` becomes HIGH to indicate that transmission is complete.

## 📊 Example Transmission

For:

```text
data_in = 10101010
```

The MOSI line transmits:

```text
1 → 0 → 1 → 0 → 1 → 0 → 1 → 0
```

For:

```text
data_in = 11001100
```

The MOSI line transmits:

```text
1 → 1 → 0 → 0 → 1 → 1 → 0 → 0
```

## 🧪 Simulation

The testbench verifies two SPI transmissions:

```text
Transmission 1:
DATA = 10101010

Transmission 2:
DATA = 11001100
```

During transmission:

```text
CS   = 0
BUSY = 1
SCLK = toggling
MOSI = serial data
```

After transmission:

```text
CS   = 1
BUSY = 0
DONE = 1
```

## 📈 Expected Simulation Output

```text
Time=... | CS=0 | SCLK=0 | MOSI=1 | BUSY=1 | DONE=0 | DATA=10101010
Time=... | CS=0 | SCLK=1 | MOSI=1 | BUSY=1 | DONE=0 | DATA=10101010
Time=... | CS=0 | SCLK=0 | MOSI=0 | BUSY=1 | DONE=0 | DATA=10101010
Time=... | CS=0 | SCLK=1 | MOSI=0 | BUSY=1 | DONE=0 | DATA=10101010
...
Time=... | CS=1 | SCLK=1 | MOSI=0 | BUSY=0 | DONE=1 | DATA=10101010
```

The waveform should show **8 serial data bits on MOSI synchronized with SCLK while CS is LOW**.

## 🛠️ Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* ModelSim / Vivado

## 📂 Project Structure

```text
spi-master-verilog/
├── README.md
├── spi_master.v
├── spi_master_tb.v
└── simulation/
    └── spi_master_waveform.png
```

## 🎯 Applications

SPI communication is commonly used in:

* Sensors
* Flash memory
* EEPROM
* ADCs and DACs
* LCD/OLED displays
* Real-time clock modules
* FPGA peripherals
* Embedded systems

## 📚 Concepts Learned

* SPI protocol
* Serial communication
* Shift registers
* Clock generation
* Chip Select control
* Counters
* RTL design
* Verilog testbench development
* Digital waveform analysis

## 👩‍💻 Author

Navaneetha

**B.Tech – Electronics and Communication Engineering**
