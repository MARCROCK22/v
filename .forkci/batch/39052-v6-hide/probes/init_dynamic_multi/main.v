struct Pos {
	n int
}

struct Cfg {
	pos   Pos
	items []Pos
}

struct Tool {}

fn Tool.sorted(n int) int {
	return n + 1
}

fn id[U](x U) U {
	return x
}

fn gap[U](c U, n int) int {
	return if c.n > n { c.n - n } else { n - c.n }
}

fn nothing[U](_ U) ?int {
	return none
}

fn run[T](x T, items []Pos) {
	index, w := 'q', true
	println(index)
	println(w)
	ys := []int{init: id(index), len: 3}
	println(ys)
	println(x.pos.n + items.len)
}

fn main() {
	run(Cfg{Pos{5}, [Pos{1}, Pos{6}, Pos{9}]}, [Pos{1}, Pos{6}, Pos{9}])
}
