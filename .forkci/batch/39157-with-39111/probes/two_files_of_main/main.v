module main

import mid

fn main() {
	g := G{
		b: mid.Box[int]{
			v: 3
		}
	}
	println(g.b.v)
}
