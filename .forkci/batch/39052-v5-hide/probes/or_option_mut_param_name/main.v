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

fn run[T](mut err T, items []Pos) {
	r := nothing(items.len) or {
		y := id(err)
		y.n
	}
	println(r)
}

fn main() {
	mut p := Pos{5}
	run(mut p, [Pos{1}, Pos{6}, Pos{9}])
	println(p.n)
}
