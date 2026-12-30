struct Item {
	a int
	b string
}

fn main() {
	$for field in Item.fields {
		list := $zero([]field.typ)
		value := $zero(?field.typ)
		println('${field.name} ${list.len} ${value == none}')
	}
}
