fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	n := 1
	t := match n {
		1 { spawn f(x) }
		else { spawn f(x) }
	}
	println(t.wait())
}

fn main() {
	run(1)
	run('s')
}
