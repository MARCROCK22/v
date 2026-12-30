import m

type Table = map[string]string

fn main() {
	t := Table({
		'a': 'b'
	})
	println(t.keys()[0] + '!')
	println(t.values()[0] + '!')
	println(t.clone().len + 1)
	println(m.make().keys() + 1)
}
