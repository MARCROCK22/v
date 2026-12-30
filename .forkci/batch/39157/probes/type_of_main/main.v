import mid

struct Item {
	name string
}

fn main() {
	g := mid.G{
		b: mid.Box[Item]{
			v: Item{'x'}
		}
	}
	println(g.b.v.name)
}
