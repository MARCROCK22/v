module other

pub struct Item {
pub:
	n int
}

pub type Any = int | string

pub enum Color {
	red
	blue
}

pub struct Holder {
pub:
	item Item
}

pub fn item() Item {
	return Item{3}
}

pub fn holder() Holder {
	return Holder{item()}
}

pub fn list() []Item {
	return [item()]
}

pub fn by() map[string]Item {
	return {
		'k': item()
	}
}

pub fn pair() [1]Item {
	return [item()]!
}

pub fn maybe() ?Item {
	return item()
}

pub fn anys() []Any {
	return [Any(4), Any('t')]
}

pub fn colors() map[string]Color {
	return {
		'k': Color.blue
	}
}

pub fn (i Item) size() int {
	return i.n
}
