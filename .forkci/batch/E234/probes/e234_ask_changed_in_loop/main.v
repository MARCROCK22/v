fn main() {
	mut items := {
		'a': [1, 2]!
	}
	for n in items['a'] {
		items['a'] = [7, 8]!
		println(n)
	}
}
