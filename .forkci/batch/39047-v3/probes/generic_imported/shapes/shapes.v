module shapes

pub struct Item {
pub:
	name string = 'shapes'
}

pub fn item_name[T](_ T) string {
	item := $zero(Item)
	return item.name
}

pub fn new_item_name[T](_ T) string {
	item := $new(Item)
	return item.name
}
