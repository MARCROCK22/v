fn same[T](x T) T {
	return x
}

fn part[T](s T) int {
	m := {
		'he': 7
	}
	return m[same(s)[0..2]]
}

fn main() {
	println(part('hello'))
}
