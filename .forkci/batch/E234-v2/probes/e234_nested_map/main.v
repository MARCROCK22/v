fn main() {
	items := {
		'x': {
			'a': [1, 2]!
		}
	}
	for n in items['x']['a'] {
		println(n)
	}
}
