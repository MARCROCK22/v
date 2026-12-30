struct Row {
	same  [3]int = [3]int{init: 7}
	count [3]int = [3]int{init: index + 1}
	name  string
}

fn main() {
	r := Row{
		name: 'a'
	}
	println(r.same[1])
	println(r.count[2])
	println(Row{}.same[2])
}
