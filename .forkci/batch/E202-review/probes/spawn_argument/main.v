import m

const limit = 10

fn twice(n int) int {
	return n * 2
}

fn main() {
	println(m.get())
	t := spawn twice(limit)
	println(t.wait())
}
