fn twice[T](value T) T {
	pair := fn [T](x T) T {
		return x
	}
	return pair[T](value)
}

fn main() {
	println(twice(1))
	println(twice('s'))
}
