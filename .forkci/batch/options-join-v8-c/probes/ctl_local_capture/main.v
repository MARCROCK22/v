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

fn main() {
	p := ?Cb(Cb(next))
	h := fn [p] () int {
		return use(p)
	}
	println(h())
}
