fn same[T](x T) T {
	return x
}

struct Item {
	s string
}

fn part[T](s T) string {
	item := Item{
		s: same(s)[0..2]
	}
	return item.s
}

fn main() {
	println(part('hello'))
}
