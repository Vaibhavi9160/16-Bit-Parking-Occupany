`timescale 1ns / 1ps
module parking_occupancy(
    input [15:0] sensor,
    input entry_sensor,
    output reg [4:0] occupied,
    output wire [4:0] available,
    output wire parking_full, parking_empty, gate_open, entry_denied,
    output wire [15:0] slot_led
);
    integer i;
    always @(*) begin
        occupied = 5'd0;
        for (i=0; i<16; i=i+1)
            occupied = occupied + {4'b0000, sensor[i]};
    end
    assign available = 5'd16 - occupied;
    assign parking_full = (occupied == 5'd16);
    assign parking_empty = (occupied == 5'd0);
    assign gate_open = entry_sensor & ~parking_full;
    assign entry_denied = entry_sensor & parking_full;
    assign slot_led = sensor;
endmodule
