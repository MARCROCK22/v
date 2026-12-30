module main

import cfg

fn check(name string, compile_time bool, run_time bool) {
	if compile_time != run_time {
		println('${name}: compile time ${compile_time}, run time ${run_time}')
	}
}

fn main() {
	mut c0 := false
	$if cfg.i64s ** 2 == 25 {
		c0 = true
	}
	check('i64s ** 2 == 25', c0, cfg.i64s ** 2 == 25)
	check('i64s ** 2 == 25', c0, true)
	mut c1 := false
	$if cfg.i32v ** 1 == -70000 {
		c1 = true
	}
	check('i32v ** 1 == -70000', c1, cfg.i32v ** 1 == -70000)
	check('i32v ** 1 == -70000', c1, true)
	println('done')
}
