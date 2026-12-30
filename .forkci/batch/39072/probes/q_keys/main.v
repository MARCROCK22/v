fn main() {
	mut t := {
		'a': 1
		'b': 2
	}
	println(t.keys()[0] + '!')
	println(t.keys().last() + '!')
	println(t.keys().join('+') + '!')
	for k in t.keys() {
		println(k + '?')
	}
}
