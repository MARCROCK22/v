module shop

pub struct Item {
pub:
	text string = made('shop')
}

pub type Thing = Item | int

fn made(value string) string {
	return value + '!'
}
