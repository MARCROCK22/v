module cells

pub struct Items {
pub:
	list []int
}

pub fn (items Items) [] (i int) int {
	return items.list[i] + 10
}
