struct Item {
	a int
	b string
}

fn show[T]() {
	$for field in T.fields {
		list := $new([]field.typ)
		values := $new(map[string]field.typ)
		println('${field.name} ${list.len} ${values.len}')
	}
}

fn main() {
	show[Item]()
}
