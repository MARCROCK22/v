fn main() {
	mut t := {
		'a': 1
		'b': 2
	}
	t.delete('a')
	println(t.len + 1)
	println('b' in t)
	t.reserve(10)
	t.clear()
	println(t.len)
}
