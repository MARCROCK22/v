fn show(items &map[string][2]int) {
	for n in (*items)['a'] {
		println(n)
	}
}

fn main() {
	items := {
		'a': [1, 2]!
	}
	show(&items)
}
