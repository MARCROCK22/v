module main

const mask = 0x10
const limit = 1_000_000
const ratio = 1.5
const size = 5
const sum = 2 + 3
const low = -0x5
const text = '0x10'

$if mask == 16 {
	const chosen_0 = 1
} $else {
	const chosen_0 = 2
}

$if 16 == mask {
	const chosen_1 = 1
} $else {
	const chosen_1 = 2
}

$if mask == 0b1_0000 {
	const chosen_2 = 1
} $else {
	const chosen_2 = 2
}

$if mask == 0o20 {
	const chosen_3 = 1
} $else {
	const chosen_3 = 2
}

$if mask != 16 {
	const chosen_4 = 1
} $else {
	const chosen_4 = 2
}

$if mask != 17 {
	const chosen_5 = 1
} $else {
	const chosen_5 = 2
}

$if mask == 10 {
	const chosen_6 = 1
} $else {
	const chosen_6 = 2
}

$if limit == 1000000 {
	const chosen_7 = 1
} $else {
	const chosen_7 = 2
}

$if limit == 0xf4240 {
	const chosen_8 = 1
} $else {
	const chosen_8 = 2
}

$if size == 0b101 {
	const chosen_9 = 1
} $else {
	const chosen_9 = 2
}

$if size == 0o5 {
	const chosen_10 = 1
} $else {
	const chosen_10 = 2
}

$if (size) == 5 {
	const chosen_11 = 1
} $else {
	const chosen_11 = 2
}

$if (size) == (0x5) {
	const chosen_12 = 1
} $else {
	const chosen_12 = 2
}

$if size == -0x5 {
	const chosen_13 = 1
} $else {
	const chosen_13 = 2
}

$if ratio == 1.50 {
	const chosen_14 = 1
} $else {
	const chosen_14 = 2
}

$if ratio != 1.50 {
	const chosen_15 = 1
} $else {
	const chosen_15 = 2
}

$if ratio >= 1.5 {
	const chosen_16 = 1
} $else {
	const chosen_16 = 2
}

$if 2 > ratio {
	const chosen_17 = 1
} $else {
	const chosen_17 = 2
}

$if sum == 5 {
	const chosen_18 = 1
} $else {
	const chosen_18 = 2
}

$if sum == 0x5 {
	const chosen_19 = 1
} $else {
	const chosen_19 = 2
}

$if low == -5 {
	const chosen_20 = 1
} $else {
	const chosen_20 = 2
}

$if low == -0b101 {
	const chosen_21 = 1
} $else {
	const chosen_21 = 2
}

$if mask + 1 == 0x11 {
	const chosen_22 = 1
} $else {
	const chosen_22 = 2
}

$if mask == 16 && size == 0x5 {
	const chosen_23 = 1
} $else {
	const chosen_23 = 2
}

$if mask == 17 || size == 0x6 {
	const chosen_24 = 1
} $else {
	const chosen_24 = 2
}

$if !(mask == 16) {
	const chosen_25 = 1
} $else {
	const chosen_25 = 2
}

$if text == '16' {
	const chosen_26 = 1
} $else {
	const chosen_26 = 2
}

$if text == '0x10' {
	const chosen_27 = 1
} $else {
	const chosen_27 = 2
}

$match size {
	0x6 {
		const matched = 1
	}
	0x5 {
		const matched = 2
	}
	$else {
		const matched = 3
	}
}
