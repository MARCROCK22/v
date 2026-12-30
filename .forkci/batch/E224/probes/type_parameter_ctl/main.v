struct Item {
	a int
	b string
}

fn show[T, K]() {
	list := $zero([]T)
	value := $zero(?T)
	values := $zero(map[K]T)
	println('${typeof(list).name} ${list.len} ${value == none} ${typeof(values).name} ${values.len}')
}

fn main() {
	show[int, string]()
	show[Item, int]()
}
