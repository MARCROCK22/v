import m

const size = 50

fn twice(n int) int {
	return n * 3
}

struct Box {
	a []int = [1].map(it + size)
	b int = twice(size)
}

fn main() {
	x := m.make[Box]()
	println("${x.a} ${x.b}")
	y := m.list[Box]()
	println("${y[0].a} ${y[0].b}")
}
