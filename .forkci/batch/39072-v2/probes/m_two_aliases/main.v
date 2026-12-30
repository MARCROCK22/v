type Table = map[string]int
type More = Table

fn main() {
	t := More({
		'a': 1
	})
	println(t.keys()[0] + '!')
	println(t.values()[0] + 1)
}
