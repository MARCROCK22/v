fn wrap[T](x T) []T {
	return [x, x]
}
struct Hold {
	name  string
	items []string
}
fn part[T](s T) string {
	return wrap(s.items)[0][1..].join('-')
}
fn main() {
	println(part(Hold{
		name: 'hello'
		items: ['a', 'b', 'c']
	}))
}
