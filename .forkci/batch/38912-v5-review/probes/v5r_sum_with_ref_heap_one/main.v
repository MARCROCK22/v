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

struct Keep {
mut:
	p &Node = unsafe { nil }
}

fn run(mut keep Keep) {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut x := Node(a)
	keep.p = &x
	old := x
	n := 1
	x = Node(7)
	println('${show(old)} ${show(x)} ${n}')
}

fn main() {
	mut keep := Keep{}
	run(mut keep)
	println(show(*keep.p))
}
