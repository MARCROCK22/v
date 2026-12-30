module main

import cfg

$if cfg.size in [4, 0x5] {
	const a_0 = 'then'
} $else {
	const a_0 = 'else'
}

$if cfg.hex in [16] {
	const a_1 = 'then'
} $else {
	const a_1 = 'else'
}

$if cfg.hex !in [16] {
	const a_2 = 'then'
} $else {
	const a_2 = 'else'
}

$if cfg.big in [3, 1000000] {
	const a_3 = 'then'
} $else {
	const a_3 = 'else'
}

$if cfg.size in [4, 6] {
	const a_4 = 'then'
} $else {
	const a_4 = 'else'
}

$if cfg.name in ['y', 'x'] {
	const a_5 = 'then'
} $else {
	const a_5 = 'else'
}

$if -cfg.minus == 5 {
	const a_6 = 'then'
} $else {
	const a_6 = 'else'
}

$if cfg.size - cfg.minus == 10 {
	const a_7 = 'then'
} $else {
	const a_7 = 'else'
}

$if -cfg.size == cfg.minus {
	const a_8 = 'then'
} $else {
	const a_8 = 'else'
}

$if cfg.minus - 1 == -6 {
	const a_9 = 'then'
} $else {
	const a_9 = 'else'
}

$if cfg.size % 2 == 1 {
	const a_10 = 'then'
} $else {
	const a_10 = 'else'
}

$if 20 - cfg.size - 3 == 12 {
	const a_11 = 'then'
} $else {
	const a_11 = 'else'
}

$if (cfg.size + 1) * 2 == 12 {
	const a_12 = 'then'
} $else {
	const a_12 = 'else'
}

$if cfg.hex | 1 == 17 {
	const a_13 = 'then'
} $else {
	const a_13 = 'else'
}

$if cfg.ratio > 1.2 {
	const a_14 = 'then'
} $else {
	const a_14 = 'else'
}

$if cfg.ratio == 1.50 {
	const a_15 = 'then'
} $else {
	const a_15 = 'else'
}

$if cfg.size == 6 && cfg.Num is int {
	const a_16 = 'then'
} $else {
	const a_16 = 'else'
}

$if cfg.Num is int && cfg.size == 6 {
	const a_17 = 'then'
} $else {
	const a_17 = 'else'
}

$if cfg.size == 5 || cfg.Num is string {
	const a_18 = 'then'
} $else {
	const a_18 = 'else'
}

$if !cfg.on || cfg.size == 5 {
	const a_19 = 'then'
} $else {
	const a_19 = 'else'
}

$if cfg.size == 6 {
	fn init() {
		println('wrong init')
	}
}

$if cfg.hex in [17] {
	fn cleanup() {
		println('wrong cleanup')
	}
}

fn main() {
	$if cfg.size in [4, 0x5] {
		println('0 then ${a_0}')
	} $else {
		println('0 else ${a_0}')
	}
	$if cfg.hex in [16] {
		println('1 then ${a_1}')
	} $else {
		println('1 else ${a_1}')
	}
	$if cfg.hex !in [16] {
		println('2 then ${a_2}')
	} $else {
		println('2 else ${a_2}')
	}
	$if cfg.big in [3, 1000000] {
		println('3 then ${a_3}')
	} $else {
		println('3 else ${a_3}')
	}
	$if cfg.size in [4, 6] {
		println('4 then ${a_4}')
	} $else {
		println('4 else ${a_4}')
	}
	$if cfg.name in ['y', 'x'] {
		println('5 then ${a_5}')
	} $else {
		println('5 else ${a_5}')
	}
	$if -cfg.minus == 5 {
		println('6 then ${a_6}')
	} $else {
		println('6 else ${a_6}')
	}
	$if cfg.size - cfg.minus == 10 {
		println('7 then ${a_7}')
	} $else {
		println('7 else ${a_7}')
	}
	$if -cfg.size == cfg.minus {
		println('8 then ${a_8}')
	} $else {
		println('8 else ${a_8}')
	}
	$if cfg.minus - 1 == -6 {
		println('9 then ${a_9}')
	} $else {
		println('9 else ${a_9}')
	}
	$if cfg.size % 2 == 1 {
		println('10 then ${a_10}')
	} $else {
		println('10 else ${a_10}')
	}
	$if 20 - cfg.size - 3 == 12 {
		println('11 then ${a_11}')
	} $else {
		println('11 else ${a_11}')
	}
	$if (cfg.size + 1) * 2 == 12 {
		println('12 then ${a_12}')
	} $else {
		println('12 else ${a_12}')
	}
	$if cfg.hex | 1 == 17 {
		println('13 then ${a_13}')
	} $else {
		println('13 else ${a_13}')
	}
	$if cfg.ratio > 1.2 {
		println('14 then ${a_14}')
	} $else {
		println('14 else ${a_14}')
	}
	$if cfg.ratio == 1.50 {
		println('15 then ${a_15}')
	} $else {
		println('15 else ${a_15}')
	}
	$if cfg.size == 6 && cfg.Num is int {
		println('16 then ${a_16}')
	} $else {
		println('16 else ${a_16}')
	}
	$if cfg.Num is int && cfg.size == 6 {
		println('17 then ${a_17}')
	} $else {
		println('17 else ${a_17}')
	}
	$if cfg.size == 5 || cfg.Num is string {
		println('18 then ${a_18}')
	} $else {
		println('18 else ${a_18}')
	}
	$if !cfg.on || cfg.size == 5 {
		println('19 then ${a_19}')
	} $else {
		println('19 else ${a_19}')
	}
}
