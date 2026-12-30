type Table = map[string]int

fn main() {
	mut t := Table({
		'a': 1
		'b': 2
	})
	mut u := t.move()
	println(u['b'] + 1)
	println(t.len + 1)
}
