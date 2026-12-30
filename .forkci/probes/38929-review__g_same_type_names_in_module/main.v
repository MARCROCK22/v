import boxes

struct Item {
	z int
}

fn top[A](_ A) string {
	b := boxes.Box[Item]{Item{1}}
	c := boxes.Box[boxes.Item]{boxes.Item{}}
	return b.names[Item, boxes.Item](boxes.Item{}) + ' ' + c.names[boxes.Item, Item](Item{2})
}

fn main() {
	println(top(1))
	println(top('s'))
}
