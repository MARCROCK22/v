fn pick[T](x T) T {
	return x
}

struct Box {
	n int = pick(3)
}

fn main() {
	pick := fn (n int) int {
		return n + 90
	}
	println(Box{}.n)
	println(pick(1))
}
