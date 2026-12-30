pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Pair[string, T]
}

pub struct Pair[A, B] {
pub:
	a A
	b B
}

fn main() {
	g := G{
		b: Pair[string, int]{
			a: 'x'
			b: 3
		}
	}
	println('${g.b.a} ${g.b.b}')
}
