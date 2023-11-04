onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc" -L xil_defaultlib -L secureip -lib xil_defaultlib xil_defaultlib.pcMem

do {wave.do}

view wave
view structure
view signals

do {pcMem.udo}

run -all

quit -force
