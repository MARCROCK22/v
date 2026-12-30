type Id = int

struct Item {
	a Id
}

fn show[T]() {
	$for field in T.fields {
		list := $zero([]field.unaliased_typ)
		println('${typeof(list).name} ${list.len}')
	}
}

fn main() {
	show[Item]()
}
