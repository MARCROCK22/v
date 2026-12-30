import mid

fn main() {
	g := mid.G{
		b: mid.Box[int]{
			v: 3
		}
	}
	h := mid.G{
		b: mid.Box[string]{
			v: 'x'
		}
	}
	println('${g.b.v} ${h.b.v}')
}
