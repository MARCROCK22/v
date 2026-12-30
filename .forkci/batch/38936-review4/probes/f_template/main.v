module main

import cfg

fn one() string {
	title := 'T'
	s := $tmpl('t.txt')
	$if cfg.size == 5 {
		return s.trim_space() + ' five'
	} $else {
		return s.trim_space() + ' other'
	}
}

fn main() {
	println(one())
	$if cfg.size == 6 {
		println('six')
	} $else {
		println('not six')
	}
}
