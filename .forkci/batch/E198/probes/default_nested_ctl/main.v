struct Row {
	same  [3]int = [3]int{init: 7}
	count [3]int = [3]int{init: index + 1}
	name  string
}

struct Grid {
	row Row
	id  int
}

fn main() {
	g := Grid{
		id: 1
	}
	println(g.row.same[1])
	println(g.row.count[2])
	println(Grid{}.row.count[1])
}
