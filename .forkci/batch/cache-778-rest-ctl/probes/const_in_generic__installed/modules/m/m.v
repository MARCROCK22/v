module m

const items = [1, 2, 3]

pub fn gen[T](v T) int {
	return items.clone().len + items.first()
}
