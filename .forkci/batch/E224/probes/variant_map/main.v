type Value = int | string

fn show[T]() {
	$for v in T.variants {
		values := $zero(map[string]v.typ)
		println('${typeof(values).name} ${values.len}')
	}
}

fn main() {
	show[Value]()
}
