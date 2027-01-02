module other

pub struct Base {
pub:
	n int
}

pub struct Item {
pub:
	n int
}

pub struct ItemBox {
pub:
	item Item
	list []Item
}

pub fn item() Item {
	return Item{3}
}

pub fn item_list() []Item {
	return [item()]
}

pub fn item_map() map[string]Item {
	return {
		'k': item()
	}
}

pub fn item_box() ItemBox {
	return ItemBox{item(), item_list()}
}

pub fn item_maybe() ?Item {
	return item()
}

pub fn item_texts() []string {
	x := item()
	list := item_list()
	by := item_map()
	return ['${item()}', '${x}', x.str(), item().str(), '${list}', '${item_list()}', '${by}', '${item_box()}']
}

pub struct TwinItem {
pub:
	n int
}

pub struct TwinItemBox {
pub:
	item TwinItem
	list []TwinItem
}

pub fn twin_item() TwinItem {
	return TwinItem{3}
}

pub fn twin_item_list() []TwinItem {
	return [twin_item()]
}

pub fn twin_item_map() map[string]TwinItem {
	return {
		'k': twin_item()
	}
}

pub fn twin_item_box() TwinItemBox {
	return TwinItemBox{twin_item(), twin_item_list()}
}

pub fn twin_item_maybe() ?TwinItem {
	return twin_item()
}

pub fn twin_item_texts() []string {
	x := twin_item()
	list := twin_item_list()
	by := twin_item_map()
	return ['${twin_item()}', '${x}', x.str(), twin_item().str(), '${list}', '${twin_item_list()}', '${by}', '${twin_item_box()}']
}
