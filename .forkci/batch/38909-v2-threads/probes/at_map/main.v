fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	m := {
		'a': spawn f(x)
	}
	t := m['a']
	println(t.wait())
}

fn main() {
	run(1)
	run('s')
}
