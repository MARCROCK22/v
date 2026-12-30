module other

pub enum Item {
	green
	red
}

struct Box {
	item Item
}

pub fn show() {
	b := Box{
		item: .red
	}
	println(b.item)
}
