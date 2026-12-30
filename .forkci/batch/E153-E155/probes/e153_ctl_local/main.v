interface Counted {
	n int
}

struct Item {
mut:
	n int
}

fn main() {
	mut p := &Counted(Item{
		n: 4
	})
	if mut p is Item {
		println(p.n)
	}
}
