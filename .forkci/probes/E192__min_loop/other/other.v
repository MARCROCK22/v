module other

pub type Item = int

pub fn (i Item) str() string {
	return 'other'
}

fn show_list(list []Item) {
	for x in list {
		println(x)
	}
}

pub fn show() {
	show_list([Item(3)])
}
