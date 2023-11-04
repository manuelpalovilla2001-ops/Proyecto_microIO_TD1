onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib pcMem_opt

do {wave.do}

view wave
view structure
view signals

do {pcMem.udo}

run -all

quit -force
