import mid

fn main() {
	g := mid.G{
		b: mid.Box[i64]{
			v: 3
		}
		v: 4
	}
	println('${typeof(g.v).name} ${g.v + g.b.v}')
}
