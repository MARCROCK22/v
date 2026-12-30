fn twice(n int) int {
	return n * 2
}

struct Own {
	name fn (int) int = twice
}

fn main() {
	println(Own{}.name(3) + 1)
	f := Own{}.name
	println(f(4) + 1)
}
