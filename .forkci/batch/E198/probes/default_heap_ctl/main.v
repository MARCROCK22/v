struct Row {
	same  [3]int = [3]int{init: 7}
	count [3]int = [3]int{init: index + 1}
	name  string
}

fn main() {
	r := &Row{}
	println(r.same[2])
	println(r.count[2])
	q := &Row{
		name: 'a'
	}
	println(q.count[1])
}
