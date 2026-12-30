struct Row {
	same  [3]int = [3]int{init: 7}
	count [3]int = [3]int{init: index + 1}
	name  string
}

type Value = Row | int

interface Named {
	name string
}

fn main() {
	v := Value(Row{})
	if v is Row {
		println(v.count[2])
	}
	n := Named(Row{ name: 'n' })
	println(n.name)
}
