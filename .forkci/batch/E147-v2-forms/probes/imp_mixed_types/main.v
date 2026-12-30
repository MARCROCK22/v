module main

import cfg

fn check(name string, compile_time bool, run_time bool) {
	if compile_time != run_time {
		println('${name}: compile time ${compile_time}, run time ${run_time}')
	}
}

fn main() {
	mut c0 := false
	$if cfg.doubled - cfg.u8v == 5 {
		c0 = true
	}
	check('doubled - u8v == 5', c0, cfg.doubled - cfg.u8v == 5)
	check('doubled - u8v == 5', c0, true)
	mut c1 := false
	$if cfg.u8v + cfg.size == 10 {
		c1 = true
	}
	check('u8v + size == 10', c1, cfg.u8v + cfg.size == 10)
	check('u8v + size == 10', c1, true)
	mut c2 := false
	$if cfg.i64s + cfg.u8v == 10 {
		c2 = true
	}
	check('i64s + u8v == 10', c2, cfg.i64s + cfg.u8v == 10)
	check('i64s + u8v == 10', c2, true)
	println('done')
}
