struct Doc {
mut:
	name string
	rows [][]int
}

fn text(mut a ?Doc) string {
	if a != none {
		return '${a.rows[1]} ${a.rows} ${a.name}'
	}
	return 'none'
}

fn main() {
	mut p := ?Doc(Doc{'d', [[1], [2, 3]]})
	println(text(mut p))

	p = none
	println(text(mut p))
}
