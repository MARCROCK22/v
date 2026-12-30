fn same[T](x T) T {
	return x
}
struct Hold {
	name  string
	items []string
}
fn part[T](s T) string {
	return same(s.name)[0..2].to_upper()
}
fn main() {
	println(part(Hold{
		name: 'hello'
		items: ['a', 'b', 'c']
	}))
}
