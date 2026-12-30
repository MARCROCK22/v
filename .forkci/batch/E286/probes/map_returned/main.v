pub struct G[T] {
pub mut:
	b map[string]T
}

fn build(b map[string]int) G[int] {
	return G{
		b: b
	}
}

fn main() {
	b := {
		'a': 3
	}
	println(build(b).b['a'])
}
