# 🔐 Secure Real-Time Sensor Data Transmission with Hardware Encryption

## 📌 Overview

This project implements a **fully hardware-based secure sensor communication system** on FPGA. An ultrasonic distance sensor (HC-SR04) is interfaced with the FPGA to measure real-time distance, and the acquired sensor data is encrypted using a custom multi-stage hardware encryption engine before being transmitted to a PC via UART.

The system ensures **confidentiality, integrity, and deterministic real-time performance**, with all encryption logic implemented purely in RTL (no processor).

---

## 🎯 Objectives

- Real-time secure sensor data acquisition  
- Fully RTL-based hardware encryption  
- Deterministic low-latency transmission  
- Reliable UART communication with integrity check  
- Correct decryption and data reconstruction on PC  

---

## 🧠 System Architecture

```
HC-SR04 Sensor → Data Formatter → Encryption Engine → Packetizer → UART TX → PC → Decryption → Display
```

---

## 📡 Sensor Interface (HC-SR04)

- TRIG pulse generated from FPGA  
- ECHO pulse width measured using **100 MHz clock**  
- Distance computed using **time-of-flight principle**  
- Output converted to **16-bit digital data** (pure RTL)  

---

## 🔐 Hardware Encryption Engine

Custom **5-stage pipelined hardware encryption**:

1. XOR Key Whitening  
2. S-Box Substitution (Non-linear mapping)  
3. Bit Permutation (Diffusion)  
4. Non-linear Mixing (Add + Shift + Rotate)  
5. Final Key Mixing with Round Constant  

### Key Scheduling
- LFSR-based dynamic key generation  
- Fully deterministic hardware operation  
- 5 clock cycle encryption latency  

---

## 📤 UART Secure Transmission

- Hardware UART implementation (115200 baud)  
- Packet format:  

```
START | ENCRYPTED DATA | CHECKSUM | STOP
```

- Ensures **data integrity and reliable communication**

---

## 💻 PC-Side Decryption

- Receives encrypted packet via serial port  
- Validates checksum  
- Applies inverse encryption stages  
- Reconstructs original distance value  
- Displays real-time sensor output  

---

## ⚙️ Tools & Platform

- FPGA Board: ZedBoard (Zynq-7000)  
- Design Tool: Xilinx Vivado  
- Language: Verilog (RTL)  
- Communication: UART  
- Sensor: HC-SR04 Ultrasonic  

---

## ✨ Key Features

- Fully hardware-based encryption (No processor)  
- Deterministic real-time operation  
- Low latency secure transmission  
- Lightweight FPGA-efficient encryption  
- Reliable UART communication with error detection  

---

## 📊 Results

- Secure real-time sensor transmission achieved  
- Confidentiality, diffusion, and non-linearity ensured  
- Correct decryption and reconstruction validated  
- Stable and deterministic system performance  

---

## 🚀 Future Scope

- AES-based hardware encryption  
- CRC-based advanced error detection  
- Multi-sensor secure IoT network  
- Cloud-based monitoring integration  

---

## 📂 Repository Structure (Example)

```
/rtl
  ├── sensor_interface.v
  ├── encryption_engine.v
  ├── uart_tx.v
  ├── lfsr_keygen.v
  ├── top.v

/sim
  ├── uart_tb.v
  ├── encryption_tb.v

/docs
  ├── block_diagram.png
  ├── architecture.png
```

---

## 👨‍💻 Team

**Team Name:** Nano Latency  

- Rohan Kishore P  
- Ramaprakash B  
- Ragul T  
- S S Jhotheeshwar  

---

## 📜 License

This project is for academic and research purposes.
