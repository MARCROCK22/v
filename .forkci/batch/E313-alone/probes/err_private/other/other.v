module other

pub struct Item {
	n int
}

fn (i Item) secret() int {
	return i.n
}

pub fn item() Item {
	return Item{3}
}
