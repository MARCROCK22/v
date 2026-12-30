struct Row {
	same  [3]int = [3]int{init: 7}
	count [3]int = [3]int{init: index + 1}
	name  string
}

struct Own {
	Row
	id int
}

fn main() {
	o := Own{
		name: 'b'
		id:   1
	}
	println(o.name)
	println(o.same[1])
	println(o.count[2])
	println(Own{}.same[0])
}
