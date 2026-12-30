module shapes

pub struct Item {
pub:
	text string = made('item')
}

pub type Maybe[T] = Item | T

fn made(value string) string {
	return value
}
