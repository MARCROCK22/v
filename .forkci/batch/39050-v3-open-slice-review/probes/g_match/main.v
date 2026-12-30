fn same[T](x T) T {
	return x
}

fn part[T](s T) int {
	return match same(s)[0..2] {
		'he' { 1 }
		else { 2 }
	}
}

fn main() {
	println(part('hello'))
}
