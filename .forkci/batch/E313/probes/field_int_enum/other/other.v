module other

pub enum Item {
	green
	red
}

struct BoxItem {
	item Item
	list []Item
	opt  ?Item
}

fn show_field_item(b BoxItem) {
	println(b.item)
	println('${b.item}')
	println(b.item.str())
	println(b.list)
	println('${b.list}')
	println(b.list.str())
	for x in b.list {
		println(x)
		println('${x}')
	}
	println(b.opt)
	println('${b.opt}')
	if v := b.opt {
		println(v)
	}
	y := b.item
	println(y)
	println('${y}')
	zs := b.list
	println(zs)
	println(b)
}

fn (b BoxItem) text() string {
	return '${b.item} ${b.list}'
}

pub fn show_item() {
	b := BoxItem{
		item: Item.red
		list: [Item.red]
		opt:  Item.red
	}
	show_field_item(b)
	println(b.text())
}

pub enum TwinItem {
	green
	red
}

struct BoxTwinItem {
	item TwinItem
	list []TwinItem
	opt  ?TwinItem
}

fn show_field_twin_item(b BoxTwinItem) {
	println(b.item)
	println('${b.item}')
	println(b.item.str())
	println(b.list)
	println('${b.list}')
	println(b.list.str())
	for x in b.list {
		println(x)
		println('${x}')
	}
	println(b.opt)
	println('${b.opt}')
	if v := b.opt {
		println(v)
	}
	y := b.item
	println(y)
	println('${y}')
	zs := b.list
	println(zs)
	println(b)
}

fn (b BoxTwinItem) text() string {
	return '${b.item} ${b.list}'
}

pub fn show_twin_item() {
	b := BoxTwinItem{
		item: TwinItem.red
		list: [TwinItem.red]
		opt:  TwinItem.red
	}
	show_field_twin_item(b)
	println(b.text())
}
