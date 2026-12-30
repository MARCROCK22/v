module main

import cfg

$if cfg.size % 0 == 1 {
	fn wrong_0() {}
}

$if cfg.level < 4 {
	fn wrong_1() {}
}

$if cfg.size << 30 == 0 {
	fn wrong_2() {}
}

$if cfg.size << 40 == 0 {
	fn wrong_3() {}
}

$if cfg.big * cfg.big == 0 {
	fn wrong_4() {}
}

$if cfg.minus ** 2 == 25 {
	fn wrong_5() {}
}

$if cfg.size ** -1 == 0 {
	fn wrong_6() {}
}

$if cfg.minus << 1 == -10 {
	fn wrong_7() {}
}

$if cfg.minus >>> 1 == 0 {
	fn wrong_8() {}
}

$if cfg.ratio / 0 > 1.0 {
	fn wrong_9() {}
}

$if cfg.doubled & 2 == 2 {
	fn wrong_10() {}
}

$if cfg.level & 4 == 4 {
	fn wrong_11() {}
}

$if cfg.made + 1 == 6 {
	fn wrong_12() {}
}

fn main() {
	println('main')
}
