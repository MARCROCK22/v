import mid

fn main() {
	g := mid.G{
		b: mid.Pair[string, int]{
			a: 'x'
			b: 3
		}
	}
	println('${g.b.a} ${g.b.b}')
}
