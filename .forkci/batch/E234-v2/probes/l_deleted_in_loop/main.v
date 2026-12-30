fn main() {
	mut items := {
		'a': [1, 2]!
	}
	for n in items['a'] {
		items.delete('a')
		println(n)
	}
	println(items.len)
}
