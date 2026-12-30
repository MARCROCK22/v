struct T {
	n int
}

fn run[U](x U) {
	f := fn (n int) []T {
		return [T{n}]
	}
	t := spawn f(4)
	r := t.wait()
	println(r[0].n)
	println(x)
}

fn main() {
	run(1)
	run('s')
}
