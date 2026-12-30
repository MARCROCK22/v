@[generated]
module main

import shapes { Box, thing }

struct Holder {
	name string
	b    Box[thing]
}

fn make(n int) Box[thing] {
	return Box[thing]{
		v: shapes.new_thing(n)
	}
}

fn find(n int) ?Box[thing] {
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
