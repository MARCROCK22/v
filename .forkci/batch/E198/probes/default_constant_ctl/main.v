struct Row {
	same  [3]int = [3]int{init: 7}
	count [3]int = [3]int{init: index + 1}
	name  string
}

const first = Row{
	name: 'a'
}

fn main() {
	println(first.same[1])
	println(first.count[2])
}
