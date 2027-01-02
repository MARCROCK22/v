type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn list_of[T](x T) []T {
	return [x, x]
}

fn show_parts[T](x T) string {
	a := (list_of(x))
	b := list_of(x)[..1]
	c := list_of(x).sorted_with_compare(fn (p &T, q &T) int {
		return 0
	})
	return '${a} | ${b} | ${list_of(x)[..1].str()} | ${c}'
}

fn main() {
	println(show_parts(7))
	println(show_parts(Id(7)))
}
