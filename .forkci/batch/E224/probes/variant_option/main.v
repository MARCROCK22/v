type Value = int | string

fn show[T]() {
	$for v in T.variants {
		value := $zero(?v.typ)
		println('${typeof(value).name} ${value == none}')
	}
}

fn main() {
	show[Value]()
}
