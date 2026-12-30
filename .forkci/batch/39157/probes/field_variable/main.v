import mid

fn main() {
	b := mid.Box[string]{
		v: 'x'
	}
	g := mid.G{
		b: b
	}
	println(g.b.v + '!')
}
