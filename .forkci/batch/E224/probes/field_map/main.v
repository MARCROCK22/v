struct Item {
	a int
	b string
}

fn show[T]() {
	$for field in T.fields {
		values := $zero(map[string]field.typ)
		println('${field.name} ${values.len}')
	}
}

fn main() {
	show[Item]()
}
