struct Holder {
	size int
}

fn show[T]() {
	$for field in T.fields {
		call := $zero(fn (Holder) field.typ)
		println('${field.name} ${isnil(call)}')
	}
}

fn main() {
	show[Holder]()
}
