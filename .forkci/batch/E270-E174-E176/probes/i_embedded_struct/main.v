interface Tagged {
	tag() int
}

struct Base {
	id int
}

fn (b Base) tag() int {
	return b.id
}

struct Item {
	Base
	n int
}

const x = Tagged(Item{
	id: 7
	n: 2
})

fn run() {
	if x is Item {
		println(x.tag())
		println(x.id + x.n)
	}
}

fn main() {
	run()
}
