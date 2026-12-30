struct Items {
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

struct Row {
	items Items
}

fn (a Row) < (b Row) bool {
	return a.items[0] < b.items[0]
}

fn test_a() {
	mut rows := [Row{Items{[3]}}, Row{Items{[1]}}]
	rows.sort()
	assert rows.map(it.items.list) == [[1], [3]]
}
