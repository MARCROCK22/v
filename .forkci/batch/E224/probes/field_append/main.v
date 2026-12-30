struct Item {
	a int
	b string
}

fn lists[T](item T) {
	$for field in T.fields {
		mut list := $zero([]field.typ)
		list << item.$(field.name)
		list << item.$(field.name)
		println(list)
	}
}

fn main() {
	lists(Item{
		a: 3
		b: 'x'
	})
}
