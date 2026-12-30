fn list() []int {
	return [1, 2].map(it * 2)
}

fn main() {
	println(list())
}
