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

$if flags & 4 == 4 {
	const a_0 = 'then'
} $else {
	const a_0 = 'else'
}

$if flags & 2 == 2 {
	const a_1 = 'then'
} $else {
	const a_1 = 'else'
}

$if flags & (1 | 4) == 5 {
	const a_2 = 'then'
} $else {
	const a_2 = 'else'
}

$if flags & 1 << 2 == 4 {
	const a_3 = 'then'
} $else {
	const a_3 = 'else'
}

$if hex & 0xf0 != 0 {
	const a_4 = 'then'
} $else {
	const a_4 = 'else'
}

$if minus & 0xff == 251 {
	const a_5 = 'then'
} $else {
	const a_5 = 'else'
}

$if size << 1 == 10 {
	const a_6 = 'then'
} $else {
	const a_6 = 'else'
}

$if size << 1 == 11 {
	const a_7 = 'then'
} $else {
	const a_7 = 'else'
}

$if 1 << size == 32 {
	const a_8 = 'then'
} $else {
	const a_8 = 'else'
}

$if minus >> 1 == -3 {
	const a_9 = 'then'
} $else {
	const a_9 = 'else'
}

$if size >>> 1 == 2 {
	const a_10 = 'then'
} $else {
	const a_10 = 'else'
}

$if size ** 2 == 25 {
	const a_11 = 'then'
} $else {
	const a_11 = 'else'
}

$if 2 ** size - 1 == 31 {
	const a_12 = 'then'
} $else {
	const a_12 = 'else'
}

$if size ** 2 != 25 {
	const a_13 = 'then'
} $else {
	const a_13 = 'else'
}

$if ~size == -6 {
	const a_14 = 'then'
} $else {
	const a_14 = 'else'
}

$if ~minus == 4 {
	const a_15 = 'then'
} $else {
	const a_15 = 'else'
}

$if ~size == 6 {
	const a_16 = 'then'
} $else {
	const a_16 = 'else'
}

$if big * 1000 == 1000000000 {
	const a_17 = 'then'
} $else {
	const a_17 = 'else'
}

$if size & 4 in [3, 4] {
	const a_18 = 'then'
} $else {
	const a_18 = 'else'
}

$if on && flags & 1 == 1 {
	const a_19 = 'then'
} $else {
	const a_19 = 'else'
}

fn main() {
	$if flags & 4 == 4 {
		println('0 then ${a_0}')
	} $else {
		println('0 else ${a_0}')
	}
	$if flags & 2 == 2 {
		println('1 then ${a_1}')
	} $else {
		println('1 else ${a_1}')
	}
	$if flags & (1 | 4) == 5 {
		println('2 then ${a_2}')
	} $else {
		println('2 else ${a_2}')
	}
	$if flags & 1 << 2 == 4 {
		println('3 then ${a_3}')
	} $else {
		println('3 else ${a_3}')
	}
	$if hex & 0xf0 != 0 {
		println('4 then ${a_4}')
	} $else {
		println('4 else ${a_4}')
	}
	$if minus & 0xff == 251 {
		println('5 then ${a_5}')
	} $else {
		println('5 else ${a_5}')
	}
	$if size << 1 == 10 {
		println('6 then ${a_6}')
	} $else {
		println('6 else ${a_6}')
	}
	$if size << 1 == 11 {
		println('7 then ${a_7}')
	} $else {
		println('7 else ${a_7}')
	}
	$if 1 << size == 32 {
		println('8 then ${a_8}')
	} $else {
		println('8 else ${a_8}')
	}
	$if minus >> 1 == -3 {
		println('9 then ${a_9}')
	} $else {
		println('9 else ${a_9}')
	}
	$if size >>> 1 == 2 {
		println('10 then ${a_10}')
	} $else {
		println('10 else ${a_10}')
	}
	$if size ** 2 == 25 {
		println('11 then ${a_11}')
	} $else {
		println('11 else ${a_11}')
	}
	$if 2 ** size - 1 == 31 {
		println('12 then ${a_12}')
	} $else {
		println('12 else ${a_12}')
	}
	$if size ** 2 != 25 {
		println('13 then ${a_13}')
	} $else {
		println('13 else ${a_13}')
	}
	$if ~size == -6 {
		println('14 then ${a_14}')
	} $else {
		println('14 else ${a_14}')
	}
	$if ~minus == 4 {
		println('15 then ${a_15}')
	} $else {
		println('15 else ${a_15}')
	}
	$if ~size == 6 {
		println('16 then ${a_16}')
	} $else {
		println('16 else ${a_16}')
	}
	$if big * 1000 == 1000000000 {
		println('17 then ${a_17}')
	} $else {
		println('17 else ${a_17}')
	}
	$if size & 4 in [3, 4] {
		println('18 then ${a_18}')
	} $else {
		println('18 else ${a_18}')
	}
	$if on && flags & 1 == 1 {
		println('19 then ${a_19}')
	} $else {
		println('19 else ${a_19}')
	}
}
