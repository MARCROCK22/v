struct Item {
	a int
	b string
}

type Value = int | string

fn show[T, S]() {
	$for field in T.fields {
		$for v in S.variants {
			lists := $zero([]field.typ)
			values := $zero(map[string]v.typ)
			println('${typeof(lists).name} ${typeof(values).name}')
		}
	}
}

fn main() {
	show[Item, Value]()
}
