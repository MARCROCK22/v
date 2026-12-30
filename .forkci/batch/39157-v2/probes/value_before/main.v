import mid

fn main() {
	g := mid.G{
		v: 4
		b: mid.Box[int]{
			v: 3
		}
	}
	println('${typeof(g.v).name} ${g.v + g.b.v}')
}
