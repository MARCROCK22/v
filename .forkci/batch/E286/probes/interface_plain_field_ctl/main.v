pub struct G[T] {
pub mut:
	a T
	b Named
}

pub interface Named {
	name() string
}

pub struct A {}

pub fn (a A) name() string {
	return 'a'
}

fn main() {
	g := G{
		a: 1
		b: A{}
	}
	println('${g.a} ${g.b.name()}')
}
