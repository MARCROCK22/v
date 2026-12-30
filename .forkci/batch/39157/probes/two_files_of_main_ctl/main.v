module main

import mid as m

fn main() {
	g := G{
		b: m.Box[int]{
			v: 3
		}
	}
	println(g.b.v)
}
