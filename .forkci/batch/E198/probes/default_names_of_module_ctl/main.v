const size = 3

const first = 20

fn seven() int {
	return 7
}

struct Row {
	same  [size]int = [size]int{init: seven()}
	count [size]int = [size]int{init: first + index}
}

fn main() {
	r := Row{}
	println(r.same[2])
	println(r.count[2])
}
