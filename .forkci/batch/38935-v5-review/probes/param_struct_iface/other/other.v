module other

pub struct Base {
pub:
	n int
}

pub interface Item {
	n int
}

struct ItemBox {
	item Item
}

pub fn item_value() Item {
	return Item(Base{3})
}

fn item_param(x Item) string {
	return '${x}'
}

fn item_param_str(x Item) string {
	return x.str()
}

fn item_cast() string {
	return '${Item(Base{3})}'
}

fn item_cast_str() string {
	return (Item(Base{3})).str()
}

fn item_loop(list []Item) string {
	mut out := ''
	for x in list {
		out += '${x}'
	}
	return out
}

fn item_ref(x &Item) string {
	return '${*x}'
}

fn item_option(x ?Item) string {
	if value := x {
		return '${value}'
	}
	return ''
}

fn item_closure() string {
	f := fn (x Item) string {
		return '${x}'
	}
	return f(item_value())
}

fn item_local() string {
	x := Item(Base{3})
	return '${x}'
}

fn item_field(b ItemBox) string {
	return '${b.item}'
}

fn (b ItemBox) text() string {
	return b.item.str()
}

pub fn item_texts() []string {
	x := item_value()
	b := ItemBox{x}
	return [item_param(x), item_param_str(x), item_cast(), item_cast_str(), item_loop([x]), item_ref(&x), item_option(x), item_closure(), item_local(), item_field(b), b.text()]
}

pub interface TwinItem {
	n int
}

struct TwinItemBox {
	item TwinItem
}

pub fn twin_item_value() TwinItem {
	return TwinItem(Base{3})
}

fn twin_item_param(x TwinItem) string {
	return '${x}'
}

fn twin_item_param_str(x TwinItem) string {
	return x.str()
}

fn twin_item_cast() string {
	return '${TwinItem(Base{3})}'
}

fn twin_item_cast_str() string {
	return (TwinItem(Base{3})).str()
}

fn twin_item_loop(list []TwinItem) string {
	mut out := ''
	for x in list {
		out += '${x}'
	}
	return out
}

fn twin_item_ref(x &TwinItem) string {
	return '${*x}'
}

fn twin_item_option(x ?TwinItem) string {
	if value := x {
		return '${value}'
	}
	return ''
}

fn twin_item_closure() string {
	f := fn (x TwinItem) string {
		return '${x}'
	}
	return f(twin_item_value())
}

fn twin_item_local() string {
	x := TwinItem(Base{3})
	return '${x}'
}

fn twin_item_field(b TwinItemBox) string {
	return '${b.item}'
}

fn (b TwinItemBox) text() string {
	return b.item.str()
}

pub fn twin_item_texts() []string {
	x := twin_item_value()
	b := TwinItemBox{x}
	return [twin_item_param(x), twin_item_param_str(x), twin_item_cast(), twin_item_cast_str(), twin_item_loop([x]), twin_item_ref(&x), twin_item_option(x), twin_item_closure(), twin_item_local(), twin_item_field(b), b.text()]
}
