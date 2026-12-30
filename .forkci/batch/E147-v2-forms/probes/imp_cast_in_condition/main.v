module main

import cfg

fn check(name string, compile_time bool, run_time bool) {
	if compile_time != run_time {
		println('${name}: compile time ${compile_time}, run time ${run_time}')
	}
}

fn main() {
	mut c0 := false
	$if u8(cfg.size) == 5 {
		c0 = true
	}
	check('u8(size) == 5', c0, u8(cfg.size) == 5)
	check('u8(size) == 5', c0, true)
	mut c1 := false
	$if u8(cfg.size) == 4 {
		c1 = true
	}
	check('u8(size) == 4', c1, u8(cfg.size) == 4)
	check('u8(size) == 4', c1, false)
	mut c2 := false
	$if i64(cfg.size) + 1 == 6 {
		c2 = true
	}
	check('i64(size) + 1 == 6', c2, i64(cfg.size) + 1 == 6)
	check('i64(size) + 1 == 6', c2, true)
	mut c3 := false
	$if int(cfg.u8v) == 5 {
		c3 = true
	}
	check('int(u8v) == 5', c3, int(cfg.u8v) == 5)
	check('int(u8v) == 5', c3, true)
	mut c4 := false
	$if u8(cfg.size) == cfg.u8v {
		c4 = true
	}
	check('u8(size) == u8v', c4, u8(cfg.size) == cfg.u8v)
	check('u8(size) == u8v', c4, true)
	mut c5 := false
	$if f64(cfg.size) > 4.5 {
		c5 = true
	}
	check('f64(size) > 4.5', c5, f64(cfg.size) > 4.5)
	check('f64(size) > 4.5', c5, true)
	mut c6 := false
	$if i64(cfg.doubled) == 10 {
		c6 = true
	}
	check('i64(doubled) == 10', c6, i64(cfg.doubled) == 10)
	check('i64(doubled) == 10', c6, true)
	println('done')
}
