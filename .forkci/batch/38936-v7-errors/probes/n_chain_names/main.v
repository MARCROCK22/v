module main

import cfg
import first
import second
import third
import fourth
import fifth

const c_first = 1
const c_second = 2

fn main() {
	a := 1
	b := 2
	c := 3
	d := 4
	$if cfg.size == 1 {
		println(first.text(a))
	} $else $if cfg.size == 2 {
		$if cfg.flags == 1 {
			println(second.text(b + c_first))
		}
	} $else $if cfg.size == 5 {
		$if cfg.flags == 1 {
			println(third.text(c))
		} $else $if cfg.flags == 2 {
			println(fourth.text(d + c_second))
		} $else {
			println('nested')
		}
	} $else {
		println('wrong else')
	}
	text := $if cfg.size == 1 {
		'wrong'
	} $else $if cfg.size == 5 {
		'expression'
	} $else $if cfg.size == 6 {
		fifth.text(1)
	} $else {
		'wrong too'
	}
	println(text)
}
