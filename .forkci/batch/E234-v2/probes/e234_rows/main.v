fn main() {
	grids := {
		'a': [[1, 2]!, [3, 4]!]!
	}
	for row in grids['a'] {
		for n in row {
			println(n)
		}
	}
}
