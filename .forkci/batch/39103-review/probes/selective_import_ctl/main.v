@[generated]
module main

import shapes { Box, Thing }

struct Holder {
	name string
	b    Box[Thing]
}

fn make(n int) Box[Thing] {
	return Box[Thing]{
		v: shapes.new_thing(n)
	}
}

fn find(n int) ?Box[Thing] {
	if n == 0 {
		return none
	}
	return make(n)
}

fn main() {
	h := Holder{
		name: 'a'
		b:    make(5)
	}
	println(h.b.v.n)
	println(Holder{}.b.v.n)
	if b := find(6) {
		println(b.v.n)
	}
	println(make(7) == make(7))
	println(make(7) == make(8))
}
