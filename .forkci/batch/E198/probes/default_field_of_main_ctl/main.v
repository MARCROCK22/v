struct Row {
	same  [3]int = [3]int{init: 7}
	count [3]int = [3]int{init: index + 1}
	name  string
}

struct Own {
	row Row
	id  int
}

fn main() {
	o := Own{
		id: 1
	}
	println(o.row.same[1])
	println(o.row.count[2])
	p := &Own{}
	println(p.row.count[1])
}
