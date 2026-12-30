fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	g := fn () {}
	if true {
		t := spawn g()
		t.wait()
	}
	t := spawn f(x)
	println(t.wait())
	if true {
		t2 := 7
		println(t2)
	}
}

fn main() {
	run(1)
	run('s')
}
