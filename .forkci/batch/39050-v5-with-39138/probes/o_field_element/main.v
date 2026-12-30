fn wrap[T](x T) []T {
	return [x, x]
}
struct Hold {
	name  string
	items []string
}
fn part[T](s T) string {
	return wrap(s.name)[0][0..2].to_upper()
}
fn main() {
	println(part(Hold{
		name: 'hello'
		items: ['a', 'b', 'c']
	}))
}
