fn main() {
	mut t := {
		'a': 1
		'b': 2
	}
	println(t.clone()['b'] + 1)
	println(t.clone().len + 1)
	println(t.clone().keys()[0] + '!')
	mut u := t.clone()
	u['c'] = 3
	println(u.len + t.len)
}
