@[has_globals]
module main

struct Inner {
	n int
}

struct Base {
	promoted Inner
}

struct Outer {
	Base
}

__global state = Inner{}

fn main() {
	$for field in state.fields {
		println('global: ${field.name}')
	}
	outer := Outer{}
	$for field in outer.promoted.fields {
		println('promoted: ${field.name}')
	}
	println(outer.promoted.n + state.n)
}
