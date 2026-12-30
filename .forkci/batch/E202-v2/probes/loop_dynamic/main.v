import m

const sizes = make()

fn make() []int {
	return [4, 5]
}

fn main() {
	for size in sizes {
		println(size)
	}
	println(m.get())
}
