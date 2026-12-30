pub struct G[T] {
pub mut:
	b map[string]T
}

fn wrap[T](m map[string]T) G[T] {
	return G{
		b: m
	}
}

fn main() {
	b := {
		'a': 3
	}
	println(wrap(b).b['a'])
}
