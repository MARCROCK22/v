type Cb = fn (int) int

type Cb2 = Cb

type Text = fn () string

struct Holder {
mut:
	cb   ?Cb
	many []?Cb
}

fn next(n int) int {
	return n + 1
}

fn far(n int) int {
	return n + 100
}

fn hello() string {
	return 'hello'
}

fn use(a ?Cb) int {
	g := a or { return -1 }
	return g(3)
}

fn pick(b bool) ?Cb {
	if b {
		return Cb(next)
	}
	return none
}

fn main() {
	println(use(pick(true)))
	println(use(pick(false)))
}
