fn count[T](items map[string][2]T) int {
	mut n := 0
	for _ in items['a'] {
		n++
	}
	return n
}

fn main() {
	println(count({
		'a': [1, 2]!
	}))
}
