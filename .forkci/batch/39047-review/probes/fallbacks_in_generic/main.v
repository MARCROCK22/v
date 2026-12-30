import shapes

struct Item {
	n int = 4
}

fn nothing() ?Item {
	return none
}

fn nothing_imported() ?shapes.Item {
	return none
}

fn run[T](_ T, ok bool) {
	a := nothing() or { $zero(Item) }
	println(a.n)
	b := nothing_imported() or { $zero(shapes.Item) }
	println(b.n)
	c := if ok { $zero(shapes.Item) } else { shapes.Item{ n: 9 } }
	println(c.n)
	d := match ok {
		true { $zero(Item) }
		else { Item{ n: 9 } }
	}
	println(d.n)
}

fn main() {
	run(1, true)
}
