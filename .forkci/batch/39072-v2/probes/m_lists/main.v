type Table = map[string][]int

fn main() {
	mut t := Table({
		'a': [1, 2]
	})
	println(t.values()[0][1] + 1)
	println(t.values()[0].last() + 1)
}
