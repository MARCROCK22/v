fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	rows := [[Item{
		text: 'given'
		size: 1
	}]!]
	row := rows[0] or { return }
	println(row[0].text)
}
