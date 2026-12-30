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
	mut x := Node(a)
	f := fn [mut x, a, b] () {
		old := x
		n := 1
		x = Node(7)
		println('${show(old)} ${show(x)} ${n}')
	}
	f()
	println(show(x))
}
