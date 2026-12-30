fn pick[T](x T) T {
	return x
}

struct Box {
	n int = pick(3)
}

fn main() {
	println(Box{}.n)
}
