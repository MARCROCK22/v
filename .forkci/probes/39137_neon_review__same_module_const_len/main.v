const n = 3

fn make_n() [n]int {
	return [10, 20, 30]!
}

const table_n = make_n()

fn main() {
	println('${table_n}')
	println(table_n.str())
	println(table_n.len)
}
