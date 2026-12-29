fn run[T](x T) {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	m := {
		'a': pair
	}
	f := m['a'] or { return }
	println(f(x))
}

fn main() {
	run(1)
	run('s')
}
