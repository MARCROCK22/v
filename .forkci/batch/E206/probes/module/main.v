import pipe

struct Item {
	s string
}

fn main() {
	println(pipe.through(1))
	println(pipe.through(Item{'q'})[1].s)
	println(pipe.items(5)[0].n)
}
