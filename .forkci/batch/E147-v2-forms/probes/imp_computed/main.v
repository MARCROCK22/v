module main

import cfg

fn check(name string, compile_time bool, run_time bool) {
	if compile_time != run_time {
		println('${name}: compile time ${compile_time}, run time ${run_time}')
	}
}

fn main() {
	mut c0 := false
	$if cfg.doubled == 10 {
		c0 = true
	}
	check('doubled == 10', c0, cfg.doubled == 10)
	check('doubled == 10', c0, true)
	mut c1 := false
	$if cfg.doubled == 11 {
		c1 = true
	}
	check('doubled == 11', c1, cfg.doubled == 11)
	check('doubled == 11', c1, false)
	mut c2 := false
	$if cfg.quad == 20 {
		c2 = true
	}
	check('quad == 20', c2, cfg.quad == 20)
	check('quad == 20', c2, true)
	mut c3 := false
	$if cfg.diff == -2 {
		c3 = true
	}
	check('diff == -2', c3, cfg.diff == -2)
	check('diff == -2', c3, true)
	mut c4 := false
	$if cfg.neg == -5 {
		c4 = true
	}
	check('neg == -5', c4, cfg.neg == -5)
	check('neg == -5', c4, true)
	mut c5 := false
	$if cfg.inv == -6 {
		c5 = true
	}
	check('inv == -6', c5, cfg.inv == -6)
	check('inv == -6', c5, true)
	mut c6 := false
	$if cfg.shl == 40 {
		c6 = true
	}
	check('shl == 40', c6, cfg.shl == 40)
	check('shl == 40', c6, true)
	mut c7 := false
	$if cfg.masked == 4 {
		c7 = true
	}
	check('masked == 4', c7, cfg.masked == 4)
	check('masked == 4', c7, true)
	mut c8 := false
	$if cfg.cube == 125 {
		c8 = true
	}
	check('cube == 125', c8, cfg.cube == 125)
	check('cube == 125', c8, true)
	mut c9 := false
	$if cfg.rest == 2 {
		c9 = true
	}
	check('rest == 2', c9, cfg.rest == 2)
	check('rest == 2', c9, true)
	mut c10 := false
	$if cfg.large {
		c10 = true
	}
	check('large', c10, cfg.large)
	check('large', c10, true)
	mut c11 := false
	$if !cfg.large {
		c11 = true
	}
	check('!large', c11, !cfg.large)
	check('!large', c11, false)
	mut c12 := false
	$if cfg.listed {
		c12 = true
	}
	check('listed', c12, cfg.listed)
	check('listed', c12, true)
	mut c13 := false
	$if cfg.sum3 == 6 {
		c13 = true
	}
	check('sum3 == 6', c13, cfg.sum3 == 6)
	check('sum3 == 6', c13, true)
	mut c14 := false
	$if cfg.same == 5 {
		c14 = true
	}
	check('same == 5', c14, cfg.same == 5)
	check('same == 5', c14, true)
	mut c15 := false
	$if cfg.nested == 5 {
		c15 = true
	}
	check('nested == 5', c15, cfg.nested == 5)
	check('nested == 5', c15, true)
	mut c16 := false
	$if cfg.triple == 3.0 {
		c16 = true
	}
	check('triple == 3.0', c16, cfg.triple == 3.0)
	check('triple == 3.0', c16, true)
	println('done')
}
