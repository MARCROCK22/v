struct Item {
	name string = make_name()
}

fn make_name() string {
	return 'made'
}

fn main() {
	item := Item{}
	println(item.name)
}
