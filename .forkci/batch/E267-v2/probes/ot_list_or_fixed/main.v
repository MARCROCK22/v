fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	one := Item{
		text: 'given'
		size: 1
	}
	rows := [[one, one]!]
	row := rows[0] or { return }
	println(row[1].text)
}
