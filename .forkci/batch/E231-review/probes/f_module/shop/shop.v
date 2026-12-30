module shop

pub struct Item {
pub:
	text string = made('shop')
}

pub struct First {
pub:
	item Item
}

pub struct Second {
pub:
	item Item
}

pub type Either = First | Second

pub fn create(text string) Either {
	return First{
		item: Item{
			text: text
		}
	}
}

fn made(value string) string {
	return value + '!'
}
