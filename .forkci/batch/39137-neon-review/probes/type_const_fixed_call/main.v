struct Holder {}

fn make_table() [3]int {
	return [7, 8, 9]!
}

const Holder.table = make_table()

fn show[T]() string {
	return '${T.table}'
}

fn main() {
	println('${Holder.table}')
	println(Holder.table.str())
	println(show[Holder]())
	println(Holder.table.len)
}
