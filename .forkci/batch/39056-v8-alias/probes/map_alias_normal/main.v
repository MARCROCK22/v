type Names = map[string]int

fn (r Names) tagged[T](x T) string {
	return 'names ${x} ${T.name}'
}

fn main() {
	u := Names({
		'a': 1
	})
	f := u.tagged[int]
	println(f(5))
}
