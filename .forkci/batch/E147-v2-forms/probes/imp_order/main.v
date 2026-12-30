module main

import cfg

fn check(name string, compile_time bool, run_time bool) {
	if compile_time != run_time {
		println('${name}: compile time ${compile_time}, run time ${run_time}')
	}
}

fn main() {
	mut c0 := false
	$if cfg.i8v < 0 {
		c0 = true
	}
	check('i8v < 0', c0, cfg.i8v < 0)
	check('i8v < 0', c0, true)
	mut c1 := false
	$if cfg.i8v > -6 {
		c1 = true
	}
	check('i8v > -6', c1, cfg.i8v > -6)
	check('i8v > -6', c1, true)
	mut c2 := false
	$if cfg.i16v >= 300 {
		c2 = true
	}
	check('i16v >= 300', c2, cfg.i16v >= 300)
	check('i16v >= 300', c2, true)
	mut c3 := false
	$if cfg.i64v > 4999999999 {
		c3 = true
	}
	check('i64v > 4999999999', c3, cfg.i64v > 4999999999)
	check('i64v > 4999999999', c3, true)
	mut c4 := false
	$if cfg.u8v < 6 {
		c4 = true
	}
	check('u8v < 6', c4, cfg.u8v < 6)
	check('u8v < 6', c4, true)
	mut c5 := false
	$if cfg.u8v < 5 {
		c5 = true
	}
	check('u8v < 5', c5, cfg.u8v < 5)
	check('u8v < 5', c5, false)
	mut c6 := false
	$if cfg.u8v <= 5 {
		c6 = true
	}
	check('u8v <= 5', c6, cfg.u8v <= 5)
	check('u8v <= 5', c6, true)
	mut c7 := false
	$if cfg.u16v > 65534 {
		c7 = true
	}
	check('u16v > 65534', c7, cfg.u16v > 65534)
	check('u16v > 65534', c7, true)
	mut c8 := false
	$if cfg.u32v > 3999999999 {
		c8 = true
	}
	check('u32v > 3999999999', c8, cfg.u32v > 3999999999)
	check('u32v > 3999999999', c8, true)
	mut c9 := false
	$if cfg.u64s > 5 {
		c9 = true
	}
	check('u64s > 5', c9, cfg.u64s > 5)
	check('u64s > 5', c9, true)
	mut c10 := false
	$if cfg.usz >= 10 {
		c10 = true
	}
	check('usz >= 10', c10, cfg.usz >= 10)
	check('usz >= 10', c10, false)
	mut c11 := false
	$if cfg.fl > 4.5 {
		c11 = true
	}
	check('fl > 4.5', c11, cfg.fl > 4.5)
	check('fl > 4.5', c11, true)
	mut c12 := false
	$if cfg.half < 2.5 {
		c12 = true
	}
	check('half < 2.5', c12, cfg.half < 2.5)
	check('half < 2.5', c12, false)
	mut c13 := false
	$if cfg.half <= 2.5 {
		c13 = true
	}
	check('half <= 2.5', c13, cfg.half <= 2.5)
	check('half <= 2.5', c13, true)
	println('done')
}
