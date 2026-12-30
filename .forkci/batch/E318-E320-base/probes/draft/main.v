const panic = add

fn add(n int) int {
	return n + 1000
}

fn main() {
	println(panic(1))
}
