type Table = map[string]int

fn text(t Table) string {
	return t.str() + '!'
}

fn plain(t map[string]int) string {
	return t.str() + '!'
}

fn size(t Table) int {
	return t.str().len + 1
}

fn main() {
	t := Table({
		'a': 1
	})
	println(text(t))
	println(plain(t))
	println(size(t))
	println(t.str() + '?')
}
