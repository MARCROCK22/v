@[has_globals]
module main

struct Inner {
	low  int
	high int
}

fn (i Inner) sum() int {
	return i.low + i.high
}

struct Base {
	promoted Inner
}

struct Middle {
	Base
}

struct Outer {
	Middle
	size int
}

struct Pair[T] {
	first  T
	second Inner
}

struct Holder {
	Pair[int]
}

enum Color {
	red
	green
}

__global app_state = Inner{}
__global app_outer = Outer{}
__global app_current = &Inner{}
__global app_color = Color.red

fn show[T](_ T) {
	holder := Holder{}
	$for field in holder.second.fields {
		println(field.name)
	}
	println(holder.first)
	println('end')
}

fn main() {
	show(1)
}
