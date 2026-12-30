pub struct G[T] {
pub mut:
	a T
	b map[string]int
}

fn main() {
	b := {
		'a': 3
	}
	g := G{
		a: 'x'
		b: b
	}
	println('${g.a} ${g.b['a']}')
}
