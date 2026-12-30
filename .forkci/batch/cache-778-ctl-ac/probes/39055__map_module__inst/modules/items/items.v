module items

fn same[T](value T) T {
	return value
}
pub struct Item {
pub:
	text string = same('item')
	size int = 3
}
