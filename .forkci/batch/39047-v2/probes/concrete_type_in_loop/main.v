struct Item {
	a int
	b string
}

struct Zero {
	n int = 4
}

fn show[T]() {
	$for field in T.fields {
		zero := $zero(Zero)
		println('${field.name} ${zero.n}')
		fresh := $new(Zero)
		println(fresh.n)
	}
}

fn main() {
	show[Item]()
}
