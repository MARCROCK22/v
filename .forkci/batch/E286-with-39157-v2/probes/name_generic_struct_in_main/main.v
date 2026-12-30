import mid

struct Box[T] {
	label T
}

fn main() {
	own := Box[string]{
		label: 'own'
	}
	g := mid.G{
		b: mid.Box[int]{
			v: 3
		}
	}
	println('${own.label} ${g.b.v}')
}
