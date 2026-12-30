struct Item {
	a int
	b string
}

fn show[T]() {
	$for field in T.fields {
		values := $zero([2]field.typ)
		println('${field.name} ${values.len} "${values[1]}"')
	}
}

fn main() {
	show[Item]()
}
