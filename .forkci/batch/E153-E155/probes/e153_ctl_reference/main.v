interface Counted {
	n int
}

struct Item {
mut:
	n int
}

fn number(p &Counted) int {
	if p is Item {
		return p.n
	}
	return 0
}

fn main() {
	p := &Counted(Item{
		n: 4
	})
	println(number(p))
}
