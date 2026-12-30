fn twice[T](v T) T {
	return v + v
}

const x = [twice(1)]

fn main() {
	println(x)
}
