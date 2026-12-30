module main

import cfg
import first
import second
import third
import fourth
import fifth

fn kind[T]() string {
	a := 1
	b := 2
	$if T is string {
		return 'string'
	} $else $if cfg.size == 1 {
		return first.text(a)
	} $else $if cfg.size == 2 {
		return second.text(b)
	}
	return 'after'
}

fn main() {
	c := 3
	d := 4
	$if macos || windows {
		println('not linux')
	} $else $if cfg.size == 1 {
		println(third.text(c))
	} $else $if cfg.size == 5 {
		println('five')
	} $else $if cfg.size == 6 {
		println(fourth.text(d))
		println(fifth.text(d))
	}
	println(kind[int]() + ' ' + kind[string]())
}
