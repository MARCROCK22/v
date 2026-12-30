module main

import cfg

$if cfg.flags & 2 == 2 {
	fn wrong_0() {}
}

$if cfg.size << 1 == 11 {
	fn wrong_1() {}
}

$if cfg.size ** 2 == 24 {
	fn wrong_2() {}
}

$if ~cfg.size == 6 {
	fn wrong_3() {}
}

$if cfg.ratio * 2 == 4.0 {
	fn wrong_4() {}
}

$if cfg.ratio + 0.5 < 1.0 {
	fn wrong_5() {}
}

$if cfg.size % 0 == 1 {
	fn wrong_6() {}
}

$if cfg.level < 4 {
	fn wrong_7() {}
}

fn main() {
	println('main')
}
