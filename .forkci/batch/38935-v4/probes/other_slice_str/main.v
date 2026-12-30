fn list() []int {
	return [1, 2]
}

fn main() {
	println(list()[..1].str())
}
