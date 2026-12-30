module main

import shapes

fn main() {
	b := shapes.Box[shapes.thing]{
		v: shapes.thing{5}
	}
	println(b.v.n)
}
