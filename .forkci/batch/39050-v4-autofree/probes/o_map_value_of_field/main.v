fn keyed[T](x T) map[string]T {
	return {
		'k': x
	}
}
struct Hold {
	name  string
	items []string
}
fn part[T](s T) string {
	return keyed(s.name)['k'][0..2].to_upper()
}
fn main() {
	println(part(Hold{
		name: 'hello'
		items: ['a', 'b', 'c']
	}))
}
