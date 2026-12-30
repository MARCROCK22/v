struct Item {
	size int
}

type Items = []Item

fn (i []Item) total() int {
	return i.len
}

fn (i []Item) last() string {
	return 'own'
}

fn main() {
	a := Items([Item{1}, Item{2}])
	println(a.total() + 1)
	println(a.last() + '!')
}
