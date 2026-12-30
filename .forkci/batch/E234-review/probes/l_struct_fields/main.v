struct Item {
	text string
	list []int
}

fn main() {
	items := {
		'a': [Item{'x', [1, 2]}, Item{'y', [3]}]!
	}
	mut out := []Item{}
	for i, item in items['a'] {
		out << item
		println('${i} ${item.text} ${item.list}')
	}
	println(out.len)
}
