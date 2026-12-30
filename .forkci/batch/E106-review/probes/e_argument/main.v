fn add(a int, b int) int {
	return a + b
}

const x = [[1, 2].map(add(it, 'a'))]

fn main() {
	println(x.len)
}
