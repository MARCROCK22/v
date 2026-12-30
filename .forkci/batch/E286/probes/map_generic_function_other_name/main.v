pub struct G[T] {
pub mut:
	b map[string]T
}

fn wrap[U](m map[string]U) G[U] {
	return G{
		b: m
	}
}

fn main() {
	b := {
		'a': 3
	}
	println(wrap(b).b['a'])
	println(wrap({
		'x': 'y'
	}).b['x'])
}
