module main

import cfg

fn check(name string, compile_time bool, run_time bool) {
	if compile_time != run_time {
		println('${name}: compile time ${compile_time}, run time ${run_time}')
	}
}

fn main() {
	mut c0 := false
	$if cfg.u8v & 4 == 4 {
		c0 = true
	}
	check('u8v & 4 == 4', c0, cfg.u8v & 4 == 4)
	check('u8v & 4 == 4', c0, true)
	mut c1 := false
	$if cfg.u8v & 2 == 2 {
		c1 = true
	}
	check('u8v & 2 == 2', c1, cfg.u8v & 2 == 2)
	check('u8v & 2 == 2', c1, false)
	mut c2 := false
	$if cfg.u8v | 2 == 7 {
		c2 = true
	}
	check('u8v | 2 == 7', c2, cfg.u8v | 2 == 7)
	check('u8v | 2 == 7', c2, true)
	mut c3 := false
	$if cfg.u8v ^ 1 == 4 {
		c3 = true
	}
	check('u8v ^ 1 == 4', c3, cfg.u8v ^ 1 == 4)
	check('u8v ^ 1 == 4', c3, true)
	mut c4 := false
	$if cfg.u8v << 1 == 10 {
		c4 = true
	}
	check('u8v << 1 == 10', c4, cfg.u8v << 1 == 10)
	check('u8v << 1 == 10', c4, true)
	mut c5 := false
	$if cfg.u8v >> 1 == 2 {
		c5 = true
	}
	check('u8v >> 1 == 2', c5, cfg.u8v >> 1 == 2)
	check('u8v >> 1 == 2', c5, true)
	mut c6 := false
	$if cfg.i64s << 31 == 10737418240 {
		c6 = true
	}
	check('i64s << 31 == 10737418240', c6, cfg.i64s << 31 == 10737418240)
	check('i64s << 31 == 10737418240', c6, true)
	mut c7 := false
	$if cfg.i8v >> 1 == -3 {
		c7 = true
	}
	check('i8v >> 1 == -3', c7, cfg.i8v >> 1 == -3)
	check('i8v >> 1 == -3', c7, true)
	mut c8 := false
	$if ~cfg.i8v == 4 {
		c8 = true
	}
	check('~i8v == 4', c8, ~cfg.i8v == 4)
	check('~i8v == 4', c8, true)
	mut c9 := false
	$if ~cfg.i64s == -6 {
		c9 = true
	}
	check('~i64s == -6', c9, ~cfg.i64s == -6)
	check('~i64s == -6', c9, true)
	mut c10 := false
	$if 1 << cfg.doubled == 1024 {
		c10 = true
	}
	check('1 << doubled == 1024', c10, 1 << cfg.doubled == 1024)
	check('1 << doubled == 1024', c10, true)
	mut c11 := false
	$if cfg.i64s & 4 == 4 {
		c11 = true
	}
	check('i64s & 4 == 4', c11, cfg.i64s & 4 == 4)
	check('i64s & 4 == 4', c11, true)
	println('done')
}
