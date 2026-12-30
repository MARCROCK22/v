struct Own {
	name fn (int) int = inc
}

fn inc(n int) int {
	return n + 1
}

fn main() {
	println(Own{}.name(5))
}
