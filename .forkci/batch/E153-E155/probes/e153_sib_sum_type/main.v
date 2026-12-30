struct Item {
mut:
	n int
}

struct Empty {}

type Shape = Empty | Item

fn number(mut p &Shape) int {
	if mut p is Item {
		return p.n
	}
	return 0
}

fn main() {
	mut p := &Shape(Item{
		n: 4
	})
	println(number(mut p))
}
