@[generated]
module main

struct generic {
	n int
}

fn make(n int) generic {
	return generic{
		n: n
	}
}

fn id[T](x T) T {
	return x
}

fn (g generic) twice() int {
	return g.n * 2
}

fn main() {
	println(id(1))
	xs := [make(1), make(2)]
	m := {
		"a": make(3)
	}
	println(xs.map(it.twice()))
	println((m["a"] or { make(0) }).n)
	o := ?generic(make(4))
	println((o or { make(0) }).twice())
}
