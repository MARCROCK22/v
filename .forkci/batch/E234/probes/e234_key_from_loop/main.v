fn main() {
	items := {
		'a': [1, 2]!
		'b': [3, 4]!
	}
	for k in ['a', 'b'] {
		for n in items[k] {
			println(n)
		}
	}
}
