fn run[T](x T) {
	f := fn [T](x T) []map[string]T {
		return [{
			'a': x
		}]
	}
	t := spawn f(x)
	println(t.wait())
}

fn main() {
	run(1)
	run('s')
}
