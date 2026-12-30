module grid

pub struct Items {
pub:
	list []int
}

pub fn (x Items) [] (i int) int {
	return x.list[i]
}

pub struct Holder {
pub:
	items Items
}

pub fn (a Holder) == (b Holder) bool {
	return a.items[0] == b.items[0]
}
