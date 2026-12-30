module other

pub enum Item {
	green
	red
}

fn show_list_item(xs []Item) {
	println(xs)
	println('${xs}')
	println(xs.str())
	println(xs[0])
	println('${xs[0]}')
	println(xs[0].str())
	println(xs.first())
	println(xs[..1])
	for x in xs {
		println(x)
		println('${x}')
		println(x.str())
	}
	for i, x in xs {
		println('${i} ${x}')
	}
	println(xs.map(it.str()))
	println(xs.map('${it}'))
	mut ys := xs.clone()
	ys << Item.red
	println(ys)
	for y in ys {
		println(y)
	}
	z := xs[0]
	println(z)
}

pub fn show_item() {
	show_list_item([Item.red, Item.red])
}

pub enum TwinItem {
	green
	red
}

fn show_list_twin_item(xs []TwinItem) {
	println(xs)
	println('${xs}')
	println(xs.str())
	println(xs[0])
	println('${xs[0]}')
	println(xs[0].str())
	println(xs.first())
	println(xs[..1])
	for x in xs {
		println(x)
		println('${x}')
		println(x.str())
	}
	for i, x in xs {
		println('${i} ${x}')
	}
	println(xs.map(it.str()))
	println(xs.map('${it}'))
	mut ys := xs.clone()
	ys << TwinItem.red
	println(ys)
	for y in ys {
		println(y)
	}
	z := xs[0]
	println(z)
}

pub fn show_twin_item() {
	show_list_twin_item([TwinItem.red, TwinItem.red])
}
