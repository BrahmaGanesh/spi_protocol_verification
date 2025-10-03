# SPI Protocol Verification Project (Day-1)

This repository contains a **SystemVerilog testbench** for verifying a simple **SPI slave module** using a **transaction-level driver and generator**. This is part of a 10-day project plan to master SPI, UART, and I2C verification.

---

## Project Overview

- Implemented a **SPI slave** FSM with bit-level shift registers.  
- Created a **transaction class** to represent SPI data packets.  
- Built a **driver** that reads transactions from a mailbox and drives the SPI interface.  
- Built a **generator** that produces random SPI transactions and sends them to the driver.  
- Top-level testbench connects all components and generates **clock & reset**.

---

## File Structure

| File | Description |
|------|-------------|
| `spi_interface.sv` | Defines SPI signals, clocking blocks, and modports for master/slave. |
| `spi_transaction.sv` | Defines `spi_transaction` class with transmit/receive data. |
| `slave.sv` | SPI slave module with FSM (IDLE → LOAD → TRANSFER → DONE). |
| `spi_driver.sv` | SPI driver class that fetches transactions and drives MOSI/CS. |
| `spi_generator.sv` | SPI generator class that produces random transactions. |
| `top.sv` | Top-level testbench instantiating interface, slave, driver, generator, and clock/reset. |

---

## How to Simulate

1. Compile all files together:
```bash
vlogan spi_interface.sv spi_transaction.sv slave.sv spi_driver.sv spi_generator.sv top.sv

2. Run the simulation:
vsim top


3. Observe the SPI transactions in the simulation console via the display() function of spi_transaction.

Next Steps
Add a monitor to log MOSI/MISO activity.
Add a scoreboard to check correctness of received data.
Expand for full SPI verification environment.

Notes
All transactions are randomized using the randomize() method.
The slave currently sends a fixed pattern (8'hA5) for testing.
Clock period is 10 time units (adjust as needed for your simulation).

## ✒️ Author
Brahma Ganesh Katrapalli — katrapallibrahmaganesh@gmail.com

----