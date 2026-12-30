type Cb = fn (int) int

type Cb2 = Cb

struct Point {
	n int
}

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
	run := fn (mut a ?&Point) int {
		h := fn [a] () int {
			g := a or { return -1 }
			return g.n
		}
		return h()
	}
	mut p := ?&Point(&Point{
		n: 7
	})
	println(run(mut p))
	if g := p {
		println(g.n)
	}
}
