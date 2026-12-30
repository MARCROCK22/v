module items

pub struct Items {
	list []int
}

pub fn new(list []int) Items {
	return Items{list}
}

pub fn (items Items) [] (i int) int {
	return items.list[i]
}

pub struct Holder {
pub:
	items Items
}

pub fn (a Holder) == (b Holder) bool {
	return a.items[0] == b.items[0]
}
