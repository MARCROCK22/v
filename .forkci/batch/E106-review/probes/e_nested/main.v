fn add(a int, b int) int {
	return a + b
}

const x = [[[1]].map(it.map(it.nothing))]

fn main() {
	println(x.len)
}
