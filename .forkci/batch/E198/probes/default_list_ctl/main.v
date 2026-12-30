struct Row {
	same  [3]int = [3]int{init: 7}
	count [3]int = [3]int{init: index + 1}
	name  string
}

fn main() {
	rows := []Row{len: 2}
	println(rows[1].same[0])
	println(rows[1].count[2])
	more := [Row{}, Row{ name: 'a' }]
	println(more[1].count[0])
	fixed := [2]Row{}
	println(fixed[1].same[2])
}
