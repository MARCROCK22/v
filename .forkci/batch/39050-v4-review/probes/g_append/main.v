fn same[T](x T) T {
	return x
}

fn part[T](s T) string {
	mut list := ['a']
	list << same(s)[0..2]
	return list.join('-')
}

fn main() {
	println(part('hello'))
}
