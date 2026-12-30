struct Item {
	a int
	b string
}

fn show[T]() {
	$for field in T.fields {
		list := $zero([]field.typ)
		value := $zero(?field.typ)
		values := $zero(map[string]field.typ)
		println(typeof(list).name)
		println(typeof(value).name)
		println(typeof(values).name)
	}
}

fn main() {
	show[Item]()
}
