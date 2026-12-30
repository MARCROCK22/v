module main

import cfg

fn check(name string, compile_time bool, run_time bool) {
	if compile_time != run_time {
		println('${name}: compile time ${compile_time}, run time ${run_time}')
	}
}

fn main() {
	mut c0 := false
	$if cfg.i8v == -5 {
		c0 = true
	}
	check('i8v == -5', c0, cfg.i8v == -5)
	check('i8v == -5', c0, true)
	mut c1 := false
	$if cfg.i8v == 5 {
		c1 = true
	}
	check('i8v == 5', c1, cfg.i8v == 5)
	check('i8v == 5', c1, false)
	mut c2 := false
	$if cfg.i16v == 300 {
		c2 = true
	}
	check('i16v == 300', c2, cfg.i16v == 300)
	check('i16v == 300', c2, true)
	mut c3 := false
	$if cfg.i32v == -70000 {
		c3 = true
	}
	check('i32v == -70000', c3, cfg.i32v == -70000)
	check('i32v == -70000', c3, true)
	mut c4 := false
	$if cfg.intv == 7 {
		c4 = true
	}
	check('intv == 7', c4, cfg.intv == 7)
	check('intv == 7', c4, true)
	mut c5 := false
	$if cfg.i64v == 5000000000 {
		c5 = true
	}
	check('i64v == 5000000000', c5, cfg.i64v == 5000000000)
	check('i64v == 5000000000', c5, true)
	mut c6 := false
	$if cfg.i64s == 5 {
		c6 = true
	}
	check('i64s == 5', c6, cfg.i64s == 5)
	check('i64s == 5', c6, true)
	mut c7 := false
	$if cfg.i64s != 5 {
		c7 = true
	}
	check('i64s != 5', c7, cfg.i64s != 5)
	check('i64s != 5', c7, false)
	mut c8 := false
	$if cfg.u8v == 5 {
		c8 = true
	}
	check('u8v == 5', c8, cfg.u8v == 5)
	check('u8v == 5', c8, true)
	mut c9 := false
	$if cfg.u8v == 4 {
		c9 = true
	}
	check('u8v == 4', c9, cfg.u8v == 4)
	check('u8v == 4', c9, false)
	mut c10 := false
	$if cfg.u8v != 4 {
		c10 = true
	}
	check('u8v != 4', c10, cfg.u8v != 4)
	check('u8v != 4', c10, true)
	mut c11 := false
	$if 5 == cfg.u8v {
		c11 = true
	}
	check('5 == u8v', c11, 5 == cfg.u8v)
	check('5 == u8v', c11, true)
	mut c12 := false
	$if cfg.u16v == 65535 {
		c12 = true
	}
	check('u16v == 65535', c12, cfg.u16v == 65535)
	check('u16v == 65535', c12, true)
	mut c13 := false
	$if cfg.u32v == 4000000000 {
		c13 = true
	}
	check('u32v == 4000000000', c13, cfg.u32v == 4000000000)
	check('u32v == 4000000000', c13, true)
	mut c14 := false
	$if cfg.u64v == 18446744073709551615 {
		c14 = true
	}
	check('u64v == 18446744073709551615', c14, cfg.u64v == 18446744073709551615)
	check('u64v == 18446744073709551615', c14, true)
	mut c15 := false
	$if cfg.u64s == 6 {
		c15 = true
	}
	check('u64s == 6', c15, cfg.u64s == 6)
	check('u64s == 6', c15, true)
	mut c16 := false
	$if cfg.usz == 9 {
		c16 = true
	}
	check('usz == 9', c16, cfg.usz == 9)
	check('usz == 9', c16, true)
	mut c17 := false
	$if cfg.isz == -9 {
		c17 = true
	}
	check('isz == -9', c17, cfg.isz == -9)
	check('isz == -9', c17, true)
	mut c18 := false
	$if cfg.fl == 5.0 {
		c18 = true
	}
	check('fl == 5.0', c18, cfg.fl == 5.0)
	check('fl == 5.0', c18, true)
	mut c19 := false
	$if cfg.fl == 5.5 {
		c19 = true
	}
	check('fl == 5.5', c19, cfg.fl == 5.5)
	check('fl == 5.5', c19, false)
	mut c20 := false
	$if cfg.half == 2.5 {
		c20 = true
	}
	check('half == 2.5', c20, cfg.half == 2.5)
	check('half == 2.5', c20, true)
	println('done')
}
