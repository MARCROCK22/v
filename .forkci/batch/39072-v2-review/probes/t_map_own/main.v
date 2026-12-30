type Table = map[string]int
type More = Table

fn (t Table) total() int {
	mut n := 0
	for _, v in t {
		n += v
	}
	return n
}

fn (t map[string]int) biggest() string {
	return 'big'
}

fn main() {
	t := Table({
		'a': 1
	})
	m := More(t)
	println(t.total() + 1)
	println(m.total() + 1)
	println(t.biggest() + '!')
	println(m.keys()[0] + '!')
}
