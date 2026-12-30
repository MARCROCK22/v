struct Item {
	name string
}

type Items = chan Item

fn main() {
	items := Items(chan Item{cap: 1})
	println(items.try_push(Item{'one'}))
	mut item := Item{}
	println(items.try_pop(mut item))
	println(item.name)
	items.close()
	println(items.closed)
}
