type Items = []int
type Table = map[string]int

struct Box {
mut:
	items shared Items
}

fn main() {
	shared items := Items([1, 2])
	shared table := Table({
		'a': 1
	})
	rlock items, table {
		println(items.last() + 1)
		println(table.keys()[0] + '!')
	}
	lock items {
		println(items.pop() + 1)
	}
}
