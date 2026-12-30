struct Unit {
	n int
}

fn (a Unit) + (b Unit) Unit {
	return Unit{
		n: a.n + b.n
	}
}

const one = Unit{
	n: 1
}

@[params]
struct Options {
	sum  Unit = one + one
	size int  = 3
}

struct Handler {
	run fn (Options) string = show
}

fn show(o Options) string {
	return '${o.sum.n} ${o.size}'
}

fn main() {
	h := Handler{}
	println(h.run())
	println(h.run(size: 5))
}
