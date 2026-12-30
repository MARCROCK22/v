fn show(mut items map[string][2]int) {
	for n in items['a'] {
		println(n)
	}
	items['b'] = [3, 4]!
	println(items.len - 1)
}

fn main() {
	mut items := {
		'a': [1, 2]!
	}
	show(mut items)
}
