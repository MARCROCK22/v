@[has_globals]
module main

struct Inner {
	n int
}

__global state = Inner{}

fn main() {
	$for item in state.fields {
		println(item.name)
	}
	println(state.n)
}
