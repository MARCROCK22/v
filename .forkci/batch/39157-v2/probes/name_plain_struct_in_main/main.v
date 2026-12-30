import mid

struct Box {
	label string
}

fn main() {
	g := mid.G{
		b: mid.Box[Box]{
			v: Box{'own'}
		}
	}
	println(g.b.v.label)
}
