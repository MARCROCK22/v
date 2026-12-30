module main

import cfg

fn check(name string, compile_time bool, run_time bool) {
	if compile_time != run_time {
		println('${name}: compile time ${compile_time}, run time ${run_time}')
	}
}

fn main() {
	mut c0 := false
	$if cfg.low ** 2 == 25 {
		c0 = true
	}
	check('low ** 2 == 25', c0, cfg.low ** 2 == 25)
	check('low ** 2 == 25', c0, true)
	mut c1 := false
	$if -cfg.size ** 2 == -25 {
		c1 = true
	}
	check('-size ** 2 == -25', c1, -cfg.size ** 2 == -25)
	check('-size ** 2 == -25', c1, true)
	mut c2 := false
	$if -cfg.low ** 2 == -25 {
		c2 = true
	}
	check('-low ** 2 == -25', c2, -cfg.low ** 2 == -25)
	check('-low ** 2 == -25', c2, true)
	mut c3 := false
	$if ~cfg.low ** 2 == -26 {
		c3 = true
	}
	check('~low ** 2 == -26', c3, ~cfg.low ** 2 == -26)
	check('~low ** 2 == -26', c3, true)
	mut c4 := false
	$if cfg.low << 1 == -10 {
		c4 = true
	}
	check('low << 1 == -10', c4, cfg.low << 1 == -10)
	check('low << 1 == -10', c4, true)
	mut c5 := false
	$if cfg.low << 3 == -40 {
		c5 = true
	}
	check('low << 3 == -40', c5, cfg.low << 3 == -40)
	check('low << 3 == -40', c5, true)
	mut c6 := false
	$if cfg.neg ** 2 == 25 {
		c6 = true
	}
	check('neg ** 2 == 25', c6, cfg.neg ** 2 == 25)
	check('neg ** 2 == 25', c6, true)
	mut c7 := false
	$if cfg.doubled ** 2 == 100 {
		c7 = true
	}
	check('doubled ** 2 == 100', c7, cfg.doubled ** 2 == 100)
	check('doubled ** 2 == 100', c7, true)
	println('done')
}
