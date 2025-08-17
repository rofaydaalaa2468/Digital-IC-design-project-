# Create the 'work' library if it doesn't already exist
vlib work

# Compile all Verilog source files into the 'work' library
vlog SPI.v
vlog SPI_RAM.v
vlog SPI_RAM_tb.v

# Add all signals from the top-level testbench and the DUT to the waveform window
add wave sim:/SPI_RAM_tb/*
#add wave -r sim:/SPI_RAM_tb/dut/*

# Run the simulation until the end of the testbench's initial block
run -all

# Exit the simulator after the simulation is finished
quit -f
