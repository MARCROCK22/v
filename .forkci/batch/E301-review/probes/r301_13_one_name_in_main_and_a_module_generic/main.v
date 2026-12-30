@[has_globals]
module main

import one

struct Mine {
	zero int
}

__global state = Mine{}

fn f[T](_ T) {
	$for field in one.state.fields {
		println(field.name)
	}
	$for field in state.fields {
		println(field.name)
	}
	println('end')
}

fn main() {
	f(1)
	one.show(1)
}
