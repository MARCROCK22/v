fn run[T](x T) {
	f := fn [T](x T) map[string][]T {
		return {
			'a': [x]
		}
	}
	t := spawn f(x)
	r := t.wait()
	println(r['a'])
}

fn main() {
	run(1)
	run('s')
}
