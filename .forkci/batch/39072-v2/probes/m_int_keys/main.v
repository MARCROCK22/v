type Table = map[int]string

fn main() {
	mut t := Table({
		5: 'x'
	})
	println(t.keys()[0] + 1)
	println(t.values()[0] + 'y')
}
