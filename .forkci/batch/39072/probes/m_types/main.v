type Table = map[string]int

fn main() {
	t := Table({
		'a': 1
	})
	println(typeof(t.keys()).name)
	println(typeof(t.values()).name)
	println(typeof(t.clone()).name)
}
