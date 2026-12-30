type Id = int

type Value = Id | string

fn show[T]() {
	$for v in T.variants {
		list := $zero([]v.typ.unaliased_typ)
		println('${typeof(list).name} ${list.len}')
	}
}

fn main() {
	show[Value]()
}
