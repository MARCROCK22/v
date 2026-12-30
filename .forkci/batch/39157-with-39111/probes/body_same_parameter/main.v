import mid

fn wrap[T](x T) T {
	g := mid.G{
		b: mid.Box[T]{
			v: x
		}
	}
	return g.b.v
}

fn main() {
	println(wrap(3) + wrap('ab').len)
}
