module user

import mid

pub fn run() int {
	g := mid.G{
		b: mid.Box[int]{
			v: 3
		}
	}
	return g.b.v
}
