type Value = int | string

fn show[T]() {
	$for v in T.variants {
		list := $zero([]v.typ)
		println('${typeof(list).name} ${list.len}')
	}
}

fn main() {
	show[Value]()
}
