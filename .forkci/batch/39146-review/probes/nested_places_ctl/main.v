const inc = add_mut

fn add_mut(mut l []int) {
	l << 7
}

struct Row {
mut:
	cells []int
}

struct Table {
mut:
	rows []Row
}

fn main() {
	mut t := Table{
		rows: [Row{}, Row{}]
	}
	add_mut(mut t.rows[1].cells)
	for mut row in t.rows {
		add_mut(mut row.cells)
	}
	println(t.rows.map(it.cells.len))
}
