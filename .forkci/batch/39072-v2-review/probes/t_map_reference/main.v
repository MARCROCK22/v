type Table = map[string]int

fn first_key(t &Table) string {
	return t.keys()[0] + '!'
}

fn raise(mut t Table) {
	for k in t.keys() {
		t[k] += t.values()[0] + 1
	}
}

fn main() {
	mut t := Table({
		'a': 1
	})
	println(first_key(&t))
	raise(mut t)
	println(t['a'])
}
