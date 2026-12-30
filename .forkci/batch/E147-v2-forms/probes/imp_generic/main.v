module main

import cfg

fn kind[T]() string {
	$if T is int && cfg.level == 5 {
		return 'int'
	} $else $if T is string && cfg.doubled == 11 {
		return 'wrong'
	} $else {
		return 'else'
	}
}

fn main() {
	println(kind[int]())
	println(kind[string]())
}
