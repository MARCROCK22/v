fn show[T](value T) string {
	return 'show ${value}'
}

struct Hold {
	text string = show(4)
}

fn main() {
	println(show('x'))
	m := map[string]Hold{}
	h := m['a']
	println(h.text)
}
