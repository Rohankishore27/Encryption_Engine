###############################################################################
# CLOCK (100 MHz PL oscillator)
###############################################################################
set_property PACKAGE_PIN Y9 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name sys_clk [get_ports clk]

###############################################################################
# ULTRASONIC SENSOR (PMOD JA)
###############################################################################

# TRIG  -> PMOD JA1
set_property PACKAGE_PIN Y11 [get_ports trig]
set_property IOSTANDARD LVCMOS33 [get_ports trig]

# ECHO  -> PMOD JA2  (via voltage divider + 10k pulldown)
set_property PACKAGE_PIN AA11 [get_ports echo]
set_property IOSTANDARD LVCMOS33 [get_ports echo]
set_property PULLDOWN true [get_ports echo]

###############################################################################
# UART TRANSMIT (PMOD JA)
###############################################################################

# UART_TX -> PMOD JA3
set_property PACKAGE_PIN Y10 [get_ports uart_tx]
set_property IOSTANDARD LVCMOS33 [get_ports uart_tx]

###############################################################################
# OPTIONAL: DRIVE STRENGTH & SLEW (clean UART waveform)
###############################################################################
set_property SLEW FAST [get_ports uart_tx]
set_property DRIVE 8 [get_ports uart_tx]