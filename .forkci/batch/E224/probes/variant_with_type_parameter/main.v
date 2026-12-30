type Value = int | string

fn show[T, K]() {
	$for v in T.variants {
		values := $zero(map[K]v.typ)
		println('${typeof(values).name} ${values.len}')
	}
}

fn main() {
	show[Value, int]()
}
