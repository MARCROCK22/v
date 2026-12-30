import m

const limit = 'main'

struct Item {
	name string = limit
}

fn main() {
	println(Item{}.name)
	println(m.get())
}
