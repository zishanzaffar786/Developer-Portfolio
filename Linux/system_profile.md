
# Linux System Profile

## 1. System Overview

The system information below was collected using an Ubuntu 24.04.5 LTS cloud virtual machine through Killercoda.

| Component | Details |
|---|---|
| Operating System | Ubuntu 24.04.5 LTS |
| Kernel Version | Linux 6.8.0-147-generic |
| Architecture | x86_64 |
| CPU Model | Intel Xeon E312xx (Sandy Bridge) |
| CPU Cores | 1 virtual CPU |
| Total RAM | 1.9 GiB |
| Available RAM | 1.4 GiB |
| Root Storage | 19 GiB |
| Storage Device | /dev/vda |
| Virtualization | KVM |

## 2. CPU Information

The `lscpu` command was used to identify the CPU model, architecture, and number of available processors.

- CPU: Intel Xeon E312xx
- Architecture: x86_64
- CPU count: 1
- Virtualization: KVM

## 3. Memory Information

The `free -h` command displayed memory usage.

- Total memory: 1.9 GiB
- Used memory: 446 MiB
- Available memory: 1.4 GiB
- Swap memory: 1.0 GiB

## 4. Storage Information

The `df -h` and `lsblk` commands were used to inspect storage.

- Root filesystem: /dev/vda1
- Total root filesystem size: 19 GiB
- Used space: 5.5 GiB
- Available space: 13 GiB
- Reported ROTA value: 1

Note: This is a virtual disk. The ROTA value is reported by the virtual machine and does not independently establish whether the physical host uses an HDD or SSD.

## 5. Binary Number Conversion

### A. Convert Decimal 75 into Binary

Repeatedly divide the decimal number by 2 and record the remainder.

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 / 2 | 37 | 1 |
| 37 / 2 | 18 | 1 |
| 18 / 2 | 9 | 0 |
| 9 / 2 | 4 | 1 |
| 4 / 2 | 2 | 0 |
| 2 / 2 | 1 | 0 |
| 1 / 2 | 0 | 1 |

Read the remainders from bottom to top.

**Answer: (75)₁₀ = (1001011)₂**

### B. Convert Binary 110101 into Decimal

Multiply each binary digit by its corresponding power of 2.

| Binary Digit | Power | Calculation |
|---|---:|---:|
| 1 | 2⁵ | 1 × 32 = 32 |
| 1 | 2⁴ | 1 × 16 = 16 |
| 0 | 2³ | 0 × 8 = 0 |
| 1 | 2² | 1 × 4 = 4 |
| 0 | 2¹ | 0 × 2 = 0 |
| 1 | 2⁰ | 1 × 1 = 1 |

Total = 32 + 16 + 0 + 4 + 0 + 1 = 53

**Answer: (110101)₂ = (53)₁₀**

## 6. How Binary Works Internally

Computers use binary because digital electronic circuits represent information using two states, commonly represented as 0 and 1.

- 0 represents a LOW or OFF state.
- 1 represents a HIGH or ON state.

These binary digits are called bits. Computers use combinations of bits to represent numbers, text, images, and other information.
