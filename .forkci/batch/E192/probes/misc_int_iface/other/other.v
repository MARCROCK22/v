module other

struct Base {
	n int
}

pub interface Item {
	n int
}

fn show_fixed_item(xs [2]Item) {
	println(xs)
	println('${xs}')
	for x in xs {
		println(x)
	}
}

fn show_variadic_item(xs ...Item) {
	println(xs)
	for x in xs {
		println('${x}')
	}
}

fn show_rows_item(rows [][]Item) {
	println(rows)
	for row in rows {
		println(row)
		println('${row[0]}')
	}
}

fn show_mut_item(mut xs []Item) {
	xs << Item(Base{3})
	println(xs)
	println('${xs}')
}

fn make_list_item() []Item {
	return [Item(Base{3})]
}

fn show_opt_item(x ?Item) {
	println(x)
	if y := x {
		println(y)
	}
}

pub fn show_item() {
	show_fixed_item([Item(Base{3}), Item(Base{3})]!)
	show_variadic_item(Item(Base{3}), Item(Base{3}))
	show_rows_item([[Item(Base{3})]])
	mut xs := [Item(Base{3})]
	show_mut_item(mut xs)
	println(xs)
	println(make_list_item())
	ys := make_list_item()
	println(ys)
	show_opt_item(Item(Base{3}))
	f := fn (list []Item) {
		println(list)
		for x in list {
			println(x)
		}
	}
	f(ys)
}

pub interface TwinItem {
	n int
}

fn show_fixed_twin_item(xs [2]TwinItem) {
	println(xs)
	println('${xs}')
	for x in xs {
		println(x)
	}
}

fn show_variadic_twin_item(xs ...TwinItem) {
	println(xs)
	for x in xs {
		println('${x}')
	}
}

fn show_rows_twin_item(rows [][]TwinItem) {
	println(rows)
	for row in rows {
		println(row)
		println('${row[0]}')
	}
}

fn show_mut_twin_item(mut xs []TwinItem) {
	xs << TwinItem(Base{3})
	println(xs)
	println('${xs}')
}

fn make_list_twin_item() []TwinItem {
	return [TwinItem(Base{3})]
}

fn show_opt_twin_item(x ?TwinItem) {
	println(x)
	if y := x {
		println(y)
	}
}

pub fn show_twin_item() {
	show_fixed_twin_item([TwinItem(Base{3}), TwinItem(Base{3})]!)
	show_variadic_twin_item(TwinItem(Base{3}), TwinItem(Base{3}))
	show_rows_twin_item([[TwinItem(Base{3})]])
	mut xs := [TwinItem(Base{3})]
	show_mut_twin_item(mut xs)
	println(xs)
	println(make_list_twin_item())
	ys := make_list_twin_item()
	println(ys)
	show_opt_twin_item(TwinItem(Base{3}))
	f := fn (list []TwinItem) {
		println(list)
		for x in list {
			println(x)
		}
	}
	f(ys)
}
