type Table = map[string]int

fn (t Table) keys() string {
	return 'own'
}

fn (t Table) total() int {
	return t.len
}

fn main() {
	t := Table({
		'a': 1
	})
	println(t.keys() + '!')
	println(t.total() + 1)
	println(t.values()[0] + 1)
}
