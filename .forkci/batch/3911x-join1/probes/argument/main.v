struct Own {
	name int = 5
}

fn add(n int) int {
	return n + 1
}

fn main() {
	println(add(Own{}.name + 1))
}
