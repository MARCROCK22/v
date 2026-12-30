fn main() {
	mut items := {
		'a': [1, 2]!
	}
	for mut n in items['a'] {
		n = n * 10
	}
	println(items['a'])
}
