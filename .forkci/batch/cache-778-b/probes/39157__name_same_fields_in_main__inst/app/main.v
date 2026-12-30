import mid

struct Box[T] {
	v T
}

fn main() {
	own := Box[string]{
		v: 'own'
	}
	g := mid.G{
		b: mid.Box[int]{
			v: 3
		}
	}
	println('${own.v} ${typeof(g.b).name}')
}
