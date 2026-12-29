fn twice[T](value T) string {
	pair := fn [T](x T) string {
		return '<${x}>'
	}
	return pair[T](value)
}

fn main() {
	println(twice(1))
	println(twice('s'))
}
