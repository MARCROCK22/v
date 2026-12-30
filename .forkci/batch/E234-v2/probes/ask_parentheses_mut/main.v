fn main() {
	mut items := {
		'a': [1, 2]!
	}
	for mut n in (items['a']) {
		n *= 2
	}
	println(items['a'][0])
	println(items['a'][1])
}
