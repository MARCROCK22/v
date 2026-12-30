module other

pub enum Item {
	green
	red
}

fn show_list(list []Item) {
	println(list)
}

pub fn show() {
	show_list([Item.red])
}
