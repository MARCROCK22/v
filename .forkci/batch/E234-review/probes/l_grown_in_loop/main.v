fn main() {
	mut items := {
		'a': ['x', 'y']!
	}
	for s in items['a'] {
		for i in 0 .. 100 {
			items['k${i}'] = ['${i}', '${i}']!
		}
		println(s)
	}
	println(items.len)
}
