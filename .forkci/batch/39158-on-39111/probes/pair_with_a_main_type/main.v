import mid

struct Item {
	s string
}

fn main() {
	g := mid.G[Item]{
		b: mid.Pair[Item, mid.Item]{
			a: Item{'x'}
			b: mid.Item{ id: 3 }
		}
	}
	println('${g.b.b.id} ${g.b.a.s}')
}
