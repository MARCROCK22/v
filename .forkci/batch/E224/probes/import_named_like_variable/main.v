import os as field

struct Item {
	a int
	b string
}

fn show[T]() {
	$for field in T.fields {
		list := $zero([]field.typ)
		println('${field.name} ${list.len}')
	}
}

fn main() {
	_ = field.args
	show[Item]()
}
