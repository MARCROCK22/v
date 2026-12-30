fn add(a int, b int) int {
	return a + b
}

const x = [[1, 2].map(nothing(it))]

fn main() {
	println(x.len)
}
