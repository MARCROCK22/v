fn main() {
	items := {
		'a': [[1, 2]!, [3, 4]!]
	}
	for n in items['a'][1] {
		println(n)
	}
}
