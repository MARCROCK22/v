import m

type Table = map[string]string

fn main() {
	t := Table({
		'a': 'b'
	})
	println(t.keys() + 1)
	println(m.Table({
		'm': 1
	}).keys() + 1)
}
