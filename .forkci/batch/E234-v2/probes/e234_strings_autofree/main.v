fn main() {
	for _ in 0 .. 3 {
		items := {
			'a': ['x'.repeat(3), 'y'.repeat(3)]!
		}
		for s in items['a'] {
			println(s)
		}
		println(items['a'][0])
	}
}
