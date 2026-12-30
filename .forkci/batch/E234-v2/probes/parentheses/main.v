fn main() {
	items := {
		'a': [1, 2]!
	}
	for i, n in (items['a']) {
		println('${i} ${n}')
	}
}
