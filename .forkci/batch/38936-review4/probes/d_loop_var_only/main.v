module main

import cfg
import field

struct S {
	a int
	b string
}

fn main() {
	println(field.f())
	$for field in S.fields {
		$if field.name == 'a' {
			println('hit ${field.name}')
		} $else {
			println('no ${field.name}')
		}
	}
}
