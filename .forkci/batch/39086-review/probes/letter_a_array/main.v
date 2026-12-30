struct A {
	n int
}

fn run[T](x T) {
	f := fn (n int) []A {
		return [A{n}]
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
