struct Counter {
mut:
	n int
}

fn run(mut c Counter, up bool) {
	old, step := if up { c, 1 } else { c, -1 }
	c.n += step
	println(old.n)
	same, other := match up {
		true { c, 2 }
		else { c, 3 }
	}
	c.n += other
	println(same.n)
}

fn main() {
	mut c := Counter{
		n: 3
	}
	run(mut c, true)
	run(mut c, false)
}
