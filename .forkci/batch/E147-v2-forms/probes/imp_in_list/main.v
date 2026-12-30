module main

import cfg

fn check(name string, compile_time bool, run_time bool) {
	if compile_time != run_time {
		println('${name}: compile time ${compile_time}, run time ${run_time}')
	}
}

fn main() {
	mut c0 := false
	$if cfg.u8v in [4, 5] {
		c0 = true
	}
	check('u8v in [4, 5]', c0, cfg.u8v in [4, 5])
	check('u8v in [4, 5]', c0, true)
	mut c1 := false
	$if cfg.u8v in [6, 7] {
		c1 = true
	}
	check('u8v in [6, 7]', c1, cfg.u8v in [6, 7])
	check('u8v in [6, 7]', c1, false)
	mut c2 := false
	$if cfg.i8v !in [5, 6] {
		c2 = true
	}
	check('i8v !in [5, 6]', c2, cfg.i8v !in [5, 6])
	check('i8v !in [5, 6]', c2, true)
	mut c3 := false
	$if cfg.i64s in [5, 6] {
		c3 = true
	}
	check('i64s in [5, 6]', c3, cfg.i64s in [5, 6])
	check('i64s in [5, 6]', c3, true)
	mut c4 := false
	$if cfg.doubled in [10, 11] {
		c4 = true
	}
	check('doubled in [10, 11]', c4, cfg.doubled in [10, 11])
	check('doubled in [10, 11]', c4, true)
	mut c5 := false
	$if cfg.doubled !in [10, 11] {
		c5 = true
	}
	check('doubled !in [10, 11]', c5, cfg.doubled !in [10, 11])
	check('doubled !in [10, 11]', c5, false)
	println('done')
}
