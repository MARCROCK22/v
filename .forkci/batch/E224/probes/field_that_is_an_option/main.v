struct Item {
	a ?int
	b ?string
}

fn show[T]() {
	$for field in T.fields {
		value := $zero(?field.typ)
		println('${field.name} ${value == none}')
	}
}

fn main() {
	show[Item]()
}
