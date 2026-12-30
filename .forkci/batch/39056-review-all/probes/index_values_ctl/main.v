struct Host {
	offset int
}

fn (h Host) rows[T](_ T) string {
	return T.name
}

fn (h Host) cells[T](_ T) string {
	return T.name
}

fn (h Host) tags[T](_ T) string {
	return T.name
}

interface Tagged {
	tags []string
}

struct Table[T] {
	Meta
	rows  [][]T
	cells []Cell[T]
}

struct Meta {
	tags []string
}

struct Cell[T] {
	rows map[string]T
}

struct Label {
	tags []string
}

const at = 0

fn run[A](t Table[A], g Tagged, a A) {
	i := 0
	println(t.rows[i][at])
	println(t.cells[i].rows['k'])
	println(t.tags[i + 1])
	println(g.tags[at])
	mut m := t.cells[0].rows.clone()
	m['z'] = a
	println(m['z'])
	x := t.rows[at]
	println(x.len)
}

fn main() {
	run(Table[int]{
		tags:  ['m', 'n']
		rows:  [[1, 2]]
		cells: [Cell[int]{{
			'k': 5
		}}]
	}, Label{['q']}, 7)
}
