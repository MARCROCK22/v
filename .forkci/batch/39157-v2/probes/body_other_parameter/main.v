import mid

fn wrap[U](x U) U {
	g := mid.G{
		b: mid.Box[U]{
			v: x
		}
	}
	return g.b.v
}

fn main() {
	println(wrap(3) + wrap('ab').len)
}
