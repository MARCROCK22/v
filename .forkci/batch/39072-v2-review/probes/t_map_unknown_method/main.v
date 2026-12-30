type Table = map[string]int

fn main() {
	t := Table({
		'a': 1
	})
	println(t.nothing() + 1)
}
