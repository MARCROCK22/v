module main

fn use_3() int {
	mut n := 0
	$if chosen_0 == 0x1 {
		n += 1
	}
	$if chosen_1 == 0x1 {
		n += 2
	}
	$if chosen_2 == 0x1 {
		n += 4
	}
	$if chosen_3 == 0x1 {
		n += 8
	}
	$if chosen_4 == 0x1 {
		n += 16
	}
	$if chosen_5 == 0x1 {
		n += 32
	}
	$if chosen_6 == 0x1 {
		n += 64
	}
	$if chosen_7 == 0x1 {
		n += 128
	}
	$if chosen_8 == 0x1 {
		n += 256
	}
	$if chosen_9 == 0x1 {
		n += 512
	}
	$if chosen_10 == 0x1 {
		n += 1024
	}
	$if chosen_11 == 0x1 {
		n += 2048
	}
	$if chosen_12 == 0x1 {
		n += 4096
	}
	$if chosen_13 == 0x1 {
		n += 8192
	}
	$if chosen_14 == 0x1 {
		n += 16384
	}
	$if chosen_15 == 0x1 {
		n += 32768
	}
	$if chosen_16 == 0x1 {
		n += 65536
	}
	$if chosen_17 == 0x1 {
		n += 131072
	}
	$if chosen_18 == 0x1 {
		n += 262144
	}
	$if chosen_19 == 0x1 {
		n += 524288
	}
	$if chosen_20 == 0x1 {
		n += 1048576
	}
	$if chosen_21 == 0x1 {
		n += 2097152
	}
	$if chosen_22 == 0x1 {
		n += 4194304
	}
	$if chosen_23 == 0x1 {
		n += 8388608
	}
	$if chosen_24 == 0x1 {
		n += 16777216
	}
	$if chosen_25 == 0x1 {
		n += 33554432
	}
	$if chosen_26 == 0x1 {
		n += 67108864
	}
	$if chosen_27 == 0x1 {
		n += 134217728
	}
	$if matched == 0b10 {
		return n
	}
	return 0
}
