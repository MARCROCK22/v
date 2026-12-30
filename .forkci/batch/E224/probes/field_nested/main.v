struct Item {
	a int
	b string
}

fn show[T]() {
	$for field in T.fields {
		lists := $zero([][]field.typ)
		options := $zero([]?field.typ)
		println('${typeof(lists).name} ${lists.len} ${typeof(options).name} ${options.len}')
	}
}

fn main() {
	show[Item]()
}
