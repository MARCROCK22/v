import mid

fn main() {
	g := mid.G{
		a: mid.Box[int]{
			v: 3
		}
		b: mid.Box[string]{
			v: 'x'
		}
	}
	println('${g.a.v} ${g.b.v}')
}
