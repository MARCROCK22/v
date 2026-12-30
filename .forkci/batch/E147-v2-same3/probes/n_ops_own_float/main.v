module main

type Num = int

const size = 5
const flags = 5
const doubled = size * 2
const level = u8(5)
const ratio = 1.5
const minus = -5
const hex = 0x10
const big = 1_000_000
const on = true
const name = 'x'

fn make() int {
	return 5
}

const made = make()

$if ratio * 2 == 3.0 {
	const a_0 = 'then'
} $else {
	const a_0 = 'else'
}

$if ratio * 2 == 4 {
	const a_1 = 'then'
} $else {
	const a_1 = 'else'
}

$if ratio + 0.5 < 1.0 {
	const a_2 = 'then'
} $else {
	const a_2 = 'else'
}

$if size / 2.0 == 2.5 {
	const a_3 = 'then'
} $else {
	const a_3 = 'else'
}

$if size + ratio > 6 {
	const a_4 = 'then'
} $else {
	const a_4 = 'else'
}

$if -(ratio - 2) == 0.5 {
	const a_5 = 'then'
} $else {
	const a_5 = 'else'
}

$if 0.1 + 0.2 == 0.3 {
	const a_6 = 'then'
} $else {
	const a_6 = 'else'
}

$if ratio / 0.5 == 3 {
	const a_7 = 'then'
} $else {
	const a_7 = 'else'
}

fn main() {
	$if ratio * 2 == 3.0 {
		println('0 then ${a_0}')
	} $else {
		println('0 else ${a_0}')
	}
	$if ratio * 2 == 4 {
		println('1 then ${a_1}')
	} $else {
		println('1 else ${a_1}')
	}
	$if ratio + 0.5 < 1.0 {
		println('2 then ${a_2}')
	} $else {
		println('2 else ${a_2}')
	}
	$if size / 2.0 == 2.5 {
		println('3 then ${a_3}')
	} $else {
		println('3 else ${a_3}')
	}
	$if size + ratio > 6 {
		println('4 then ${a_4}')
	} $else {
		println('4 else ${a_4}')
	}
	$if -(ratio - 2) == 0.5 {
		println('5 then ${a_5}')
	} $else {
		println('5 else ${a_5}')
	}
	$if 0.1 + 0.2 == 0.3 {
		println('6 then ${a_6}')
	} $else {
		println('6 else ${a_6}')
	}
	$if ratio / 0.5 == 3 {
		println('7 then ${a_7}')
	} $else {
		println('7 else ${a_7}')
	}
}
