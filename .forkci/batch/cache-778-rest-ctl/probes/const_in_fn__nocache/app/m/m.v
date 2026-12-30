module m

const items = [1, 2, 3]

pub fn n() int {
	return items.clone().len + items.first()
}
