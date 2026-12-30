fn same[T](x T) T {
	return x
}

fn part[T](s T) int {
	return same(s)[0..].clone()[0..].clone()[0..].clone()[0..].clone()[0..].clone()[0..].clone()[0..].clone()[0..].clone()[0..].clone()[0..].clone()[0..].clone()[0..].clone()[0..].clone()[0..].clone()[0..].clone()[0..].clone()[0..].len
}

fn main() {
	println(part([1, 2, 3]))
}
