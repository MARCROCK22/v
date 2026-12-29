fn one[T](value T) map[string]T {
	pair := fn [T](x T) map[string]T {
		return {
			'a': x
		}
	}
	return pair[T](value)
}

fn main() {
	println(one(1))
	println(one('s'))
}
