import mid

fn main() {
	g := mid.G[string]{
		b: mid.Pair[string, mid.Item]{ a: 'x', b: mid.Item{ id: 4 } }
	}
	println('${g.b.a} ${g.b.b.id}')
}
