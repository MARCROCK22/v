fn main() {
	items := {
		'a': [4, 5, 6]!
	}
	for n in items['a'] {
		if n == 4 {
			continue
		}
		println(n)
		if n == 5 {
			break
		}
	}
}
