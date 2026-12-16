# 16-Slot Parking Occupancy Controller (Verilog)

A combinational Verilog HDL design and testbench for monitoring a 16-slot parking lot, computing real-time occupied and available slot counts, driving per-slot indicator LEDs, and controlling entry gate access.

## Repository Structure

```text
.
├── src/
│   └── parking_occupancy.v        # Synthesizable RTL design
├── tb/
│   └── parking_occupancy_tb.v     # XSim interactive simulation testbench
├── assets/
│   ├── rtl_schematic.jpg          # Elaborated RTL schematic (20 cells, 47 I/O ports, 103 nets)
│   ├── device_layout.jpg          # FPGA device floorplan view (X0Y0–X1Y6)
│   └── simulation_demo.mp4        # Simulation result demo video
└── README.md
```

## Module Overview (`parking_occupancy`)

### Ports

| Signal | Direction | Width | Description |
| --- | --- | --- | --- |
| `sensor` | `input` | 16-bit (`[15:0]`) | Slot occupancy sensors (`1` = occupied, `0` = empty) |
| `entry_sensor` | `input` | 1-bit | Vehicle presence detection at the entry gate |
| `occupied` | `output reg` | 5-bit (`[4:0]`) | Total number of occupied slots (`0` to `16`) |
| `available` | `output wire` | 5-bit (`[4:0]`) | Remaining available slots (`16 - occupied`) |
| `parking_full` | `output wire` | 1-bit | High when all 16 slots are occupied (`occupied == 16`) |
| `parking_empty` | `output wire` | 1-bit | High when no slots are occupied (`occupied == 0`) |
| `gate_open` | `output wire` | 1-bit | High when `entry_sensor` is active and `!parking_full` |
| `entry_denied` | `output wire` | 1-bit | High when `entry_sensor` is active and `parking_full` |
| `slot_led` | `output wire` | 16-bit (`[15:0]`) | Direct per-slot LED status mirroring `sensor` |

### Behavior

- **Slot Counting:** Sums all 16 bits of `sensor` combinatorially to calculate `occupied`, and derives `available = 5'd16 - occupied`.
- **Status Flags:** Asserts `parking_full` at 16 occupied slots and `parking_empty` at 0 occupied slots.
- **Gate Control:** Opens the gate (`gate_open`) when a vehicle arrives at the entry (`entry_sensor == 1`) and space is available; otherwise asserts `entry_denied`.
- **Testbench (`parking_occupancy_tb`):** Instantiates `parking_occupancy` and provides a `heartbeat` signal toggling every `5 ns` to keep simulation time advancing during interactive Xilinx XSim sessions driven externally (e.g., via Python).

## Synthesis & Simulation Results

### RTL Schematic

![RTL Schematic](assets/rtl_schematic.jpg)

### FPGA Device View

![FPGA Device Layout](assets/device_layout.jpg)

### Simulation Demo Video

- [Watch / Download Simulation Demo (`assets/simulation_demo.mp4`)](assets/simulation_demo.mp4)
