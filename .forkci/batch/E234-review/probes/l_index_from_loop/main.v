fn main() {
	grids := {
		'a': [[1, 2]!, [3, 4]!]!
	}
	for i in 0 .. 2 {
		for n in grids['a'][i] {
			println(n)
		}
	}
}
