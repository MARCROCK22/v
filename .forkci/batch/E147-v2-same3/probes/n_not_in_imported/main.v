module main

import cfg

$if cfg.minus !in [3, 5] {
	const a_0 = 'then'
} $else {
	const a_0 = 'else'
}

$if cfg.size !in [3, 5] {
	const a_1 = 'then'
} $else {
	const a_1 = 'else'
}

$if cfg.hex !in [16] {
	const a_2 = 'then'
} $else {
	const a_2 = 'else'
}

$if cfg.name !in ['y', 'z'] {
	const a_3 = 'then'
} $else {
	const a_3 = 'else'
}

$if cfg.name !in ['x'] {
	const a_4 = 'then'
} $else {
	const a_4 = 'else'
}

$if cfg.on && cfg.size !in [4] && cfg.size in [5] {
	const a_5 = 'then'
} $else {
	const a_5 = 'else'
}

$if cfg.size + 1 !in [5, 7] {
	const a_6 = 'then'
} $else {
	const a_6 = 'else'
}

$if !(cfg.size !in [5]) {
	const a_7 = 'then'
} $else {
	const a_7 = 'else'
}

fn main() {
	$if cfg.minus !in [3, 5] {
		println('0 then ${a_0}')
	} $else {
		println('0 else ${a_0}')
	}
	$if cfg.size !in [3, 5] {
		println('1 then ${a_1}')
	} $else {
		println('1 else ${a_1}')
	}
	$if cfg.hex !in [16] {
		println('2 then ${a_2}')
	} $else {
		println('2 else ${a_2}')
	}
	$if cfg.name !in ['y', 'z'] {
		println('3 then ${a_3}')
	} $else {
		println('3 else ${a_3}')
	}
	$if cfg.name !in ['x'] {
		println('4 then ${a_4}')
	} $else {
		println('4 else ${a_4}')
	}
	$if cfg.on && cfg.size !in [4] && cfg.size in [5] {
		println('5 then ${a_5}')
	} $else {
		println('5 else ${a_5}')
	}
	$if cfg.size + 1 !in [5, 7] {
		println('6 then ${a_6}')
	} $else {
		println('6 else ${a_6}')
	}
	$if !(cfg.size !in [5]) {
		println('7 then ${a_7}')
	} $else {
		println('7 else ${a_7}')
	}
}
