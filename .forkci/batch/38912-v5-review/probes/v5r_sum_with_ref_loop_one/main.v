struct Item {
	n int
}

type Node = &Item | int

fn show(v Node) string {
	return match v {
		&Item { '${v.n}' }
		int { '${v}' }
	}
}

fn main() {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut xs := [Node(a)]
	for mut x in xs {
		old := x
		n := 1
		x = Node(7)
		println('${show(old)} ${show(x)} ${n}')
	}
	println(show(xs[0]))
}
