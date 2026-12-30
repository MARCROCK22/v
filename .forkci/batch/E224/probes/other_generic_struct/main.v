struct Item {
	a int
	b string
}

struct Box[T] {
	value T
}

fn show[T]() {
	$for field in T.fields {
		box := $zero(Box[field.typ])
		println('${field.name} "${box.value}"')
	}
}

fn main() {
	show[Item]()
}
