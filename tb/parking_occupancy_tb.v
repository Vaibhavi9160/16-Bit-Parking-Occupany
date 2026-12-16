`timescale 1ns / 1ps
module parking_occupancy_tb;
    reg [15:0] sensor = 16'h0000;
    reg entry_sensor = 1'b0;
    wire [4:0] occupied, available;
    wire parking_full, parking_empty, gate_open, entry_denied;
    wire [15:0] slot_led;
    parking_occupancy uut (
        .sensor(sensor), .entry_sensor(entry_sensor),
        .occupied(occupied), .available(available),
        .parking_full(parking_full), .parking_empty(parking_empty),
        .gate_open(gate_open), .entry_denied(entry_denied), .slot_led(slot_led)
    );
    // Keeps simulation time advancing during interactive run commands.
    // Not part of the synthesizable design.
    reg heartbeat = 0;
    always #5 heartbeat = ~heartbeat;
    // No $finish: Python stops XSim when the demo ends.
endmodule
