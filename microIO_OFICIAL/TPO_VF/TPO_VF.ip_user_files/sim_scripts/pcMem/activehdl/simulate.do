onbreak {quit -force}
onerror {quit -force}

asim +access +r +m+pcMem -L xil_defaultlib -L secureip -O5 xil_defaultlib.pcMem

do {wave.do}

view wave
view structure

do {pcMem.udo}

run -all

endsim

quit -force
