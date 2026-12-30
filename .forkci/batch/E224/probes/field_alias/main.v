type Id = int

struct Item {
	a Id
	b []Id
}

fn show[T]() {
	$for field in T.fields {
		value := $zero(field.typ)
		list := $zero([]field.typ)
		println('${typeof(value).name} ${typeof(list).name}')
	}
}

fn main() {
	show[Item]()
}
