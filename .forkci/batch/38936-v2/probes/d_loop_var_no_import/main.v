module main

import cfg

struct S {
	a int
	b string
}

fn main() {
	$for field in S.fields {
		$if field.name == 'a' && cfg.size == 5 {
			println('hit ${field.name}')
		} $else {
			println('no ${field.name}')
		}
	}
}
