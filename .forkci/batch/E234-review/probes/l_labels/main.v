fn main() {
	items := {
		'a': [1, 2]!
		'b': [3, 4]!
	}
	outer: for n in items['a'] {
		for m in items['b'] {
			if m == 4 {
				continue outer
			}
			println('${n} ${m}')
		}
	}
}
