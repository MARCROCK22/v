module other

pub type Item = int

pub fn (i Item) str() string {
	return 'item ${int(i)}'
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
	ys << Item(3)
	println(ys)
	for y in ys {
		println(y)
	}
	z := xs[0]
	println(z)
}

pub fn show_item() {
	show_list_item([Item(3), Item(3)])
}

pub type TwinItem = int

pub fn (i TwinItem) str() string {
	return 'item ${int(i)}'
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
	ys << TwinItem(3)
	println(ys)
	for y in ys {
		println(y)
	}
	z := xs[0]
	println(z)
}

pub fn show_twin_item() {
	show_list_twin_item([TwinItem(3), TwinItem(3)])
}
