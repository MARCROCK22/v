type Table = map[string]int

fn main() {
	mut t := Table({
		'a': 1
		'b': 2
	})
	println(t.values()[1] + 1)
	println(t.values().last() + 1)
	for v in t.values() {
		println(v + 1)
	}
}
