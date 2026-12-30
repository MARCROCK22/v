interface Counted {
	n int
}

struct Item {
mut:
	n int
}

fn number(mut p &Counted) int {
	match mut p {
		Item { return p.n }
		else { return 0 }
	}
}

fn main() {
	mut p := &Counted(Item{
		n: 4
	})
	println(number(mut p))
}
