import other { Id, Item }

fn items() []Item {
	return [Item{1}]
}

fn list() []Id {
	return [Id(2)]
}

fn by() map[string]Id {
	return {
		'k': Id(3)
	}
}

fn main() {
	println(items())
	println(items()[0].twice())
	println(list())
	println(by())
	println(other.ids())
}
