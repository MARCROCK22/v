struct Counter {
mut:
	n int
}

fn run(mut o ?&Counter, c &Counter) {
	if o != none {
		old, step := o, 1
		println(voidptr(old) == voidptr(c))
		println(old.n + step)
	}
}

fn main() {
	mut c := &Counter{
		n: 3
	}
	mut o := ?&Counter(c)
	run(mut o, c)
}
