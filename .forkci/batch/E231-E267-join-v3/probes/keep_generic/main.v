fn first[T](list []T, other T) T {
	return list[0] or { other }
}

fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	println(first([4], 0))
	println(first([]string{}, 'x'))
	println(first([]Item{}, Item{
		text: 'other'
		size: 2
	}).text)
}
