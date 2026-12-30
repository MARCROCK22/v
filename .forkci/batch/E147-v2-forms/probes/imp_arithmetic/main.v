module main

import cfg

fn check(name string, compile_time bool, run_time bool) {
	if compile_time != run_time {
		println('${name}: compile time ${compile_time}, run time ${run_time}')
	}
}

fn main() {
	mut c0 := false
	$if cfg.u8v + 1 == 6 {
		c0 = true
	}
	check('u8v + 1 == 6', c0, cfg.u8v + 1 == 6)
	check('u8v + 1 == 6', c0, true)
	mut c1 := false
	$if cfg.u8v * 2 == 10 {
		c1 = true
	}
	check('u8v * 2 == 10', c1, cfg.u8v * 2 == 10)
	check('u8v * 2 == 10', c1, true)
	mut c2 := false
	$if cfg.u8v / 2 == 2 {
		c2 = true
	}
	check('u8v / 2 == 2', c2, cfg.u8v / 2 == 2)
	check('u8v / 2 == 2', c2, true)
	mut c3 := false
	$if cfg.u8v % 3 == 2 {
		c3 = true
	}
	check('u8v % 3 == 2', c3, cfg.u8v % 3 == 2)
	check('u8v % 3 == 2', c3, true)
	mut c4 := false
	$if cfg.u8v - 1 == 4 {
		c4 = true
	}
	check('u8v - 1 == 4', c4, cfg.u8v - 1 == 4)
	check('u8v - 1 == 4', c4, true)
	mut c5 := false
	$if cfg.i8v + 1 == -4 {
		c5 = true
	}
	check('i8v + 1 == -4', c5, cfg.i8v + 1 == -4)
	check('i8v + 1 == -4', c5, true)
	mut c6 := false
	$if cfg.i8v / 2 == -2 {
		c6 = true
	}
	check('i8v / 2 == -2', c6, cfg.i8v / 2 == -2)
	check('i8v / 2 == -2', c6, true)
	mut c7 := false
	$if cfg.i8v % 3 == -2 {
		c7 = true
	}
	check('i8v % 3 == -2', c7, cfg.i8v % 3 == -2)
	check('i8v % 3 == -2', c7, true)
	mut c8 := false
	$if cfg.i16v * 100 == 30000 {
		c8 = true
	}
	check('i16v * 100 == 30000', c8, cfg.i16v * 100 == 30000)
	check('i16v * 100 == 30000', c8, true)
	mut c9 := false
	$if cfg.i64s * 3 == 15 {
		c9 = true
	}
	check('i64s * 3 == 15', c9, cfg.i64s * 3 == 15)
	check('i64s * 3 == 15', c9, true)
	mut c10 := false
	$if cfg.u64s - 1 == 5 {
		c10 = true
	}
	check('u64s - 1 == 5', c10, cfg.u64s - 1 == 5)
	check('u64s - 1 == 5', c10, true)
	mut c11 := false
	$if cfg.doubled + cfg.quad == 30 {
		c11 = true
	}
	check('doubled + quad == 30', c11, cfg.doubled + cfg.quad == 30)
	check('doubled + quad == 30', c11, true)
	mut c12 := false
	$if cfg.u8v + cfg.sum3 == 11 {
		c12 = true
	}
	check('u8v + sum3 == 11', c12, cfg.u8v + cfg.sum3 == 11)
	check('u8v + sum3 == 11', c12, true)
	mut c13 := false
	$if -cfg.i8v == 5 {
		c13 = true
	}
	check('-i8v == 5', c13, -cfg.i8v == 5)
	check('-i8v == 5', c13, true)
	mut c14 := false
	$if -cfg.i64s == -5 {
		c14 = true
	}
	check('-i64s == -5', c14, -cfg.i64s == -5)
	check('-i64s == -5', c14, true)
	mut c15 := false
	$if cfg.half * 4 == 10.0 {
		c15 = true
	}
	check('half * 4 == 10.0', c15, cfg.half * 4 == 10.0)
	check('half * 4 == 10.0', c15, true)
	mut c16 := false
	$if 2 * cfg.u8v + 1 == 11 {
		c16 = true
	}
	check('2 * u8v + 1 == 11', c16, 2 * cfg.u8v + 1 == 11)
	check('2 * u8v + 1 == 11', c16, true)
	println('done')
}
