import m

fn g() string {
	return m.Box{k: 4}.s()
}

fn main() {
	c := true
	b := if c { m.Box{} } else { m.Box{k: 1} }
	println(b.s())
	d := match c {
		true { m.Box{k: 2} }
		false { m.Box{} }
	}
	println(d.s())
	f := fn () string {
		return m.Box{k: 3}.s()
	}
	println(f())
	for x in [1] {
		println(m.Box{k: x}.s())
	}
	println("${m.Box{}.b} ${m.Box{}.c}")
	t := spawn g()
	println(t.wait())
	defer {
		println(m.Box{k: 8}.s())
	}
}
