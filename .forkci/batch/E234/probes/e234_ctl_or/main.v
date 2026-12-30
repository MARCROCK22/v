fn main() {
	items := {
		'a': [4, 5, 6]!
	}
	for n in items['a'] or { [0, 0, 0]! } {
		println(n)
	}
}
