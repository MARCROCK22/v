import mid

struct G[T] {
	b []T
}

fn main() {
	own := G{
		b: ['own']
	}
	g := mid.G{
		b: mid.Box[int]{
			v: 3
		}
	}
	println('${own.b[0]} ${g.b.v}')
}
