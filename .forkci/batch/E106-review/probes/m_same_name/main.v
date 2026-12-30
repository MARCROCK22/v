import m

struct Item {
	size f64
}

const own = [[1, 2].map(Item{it})]
const theirs = [[1, 2].map(m.make(it))]
const both = [m.items.map(Item{it.size})]

fn main() {
	println(own[0][1].size)
	println(theirs[0][1].name + '!')
	println(both[0][1].size)
}
