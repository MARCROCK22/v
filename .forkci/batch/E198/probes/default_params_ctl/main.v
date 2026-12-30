@[params]
struct Options {
	same  [3]int = [3]int{init: 7}
	count [3]int = [3]int{init: index + 1}
	id    int
}

fn sum(o Options) int {
	return o.same[0] + o.same[1] + o.same[2] + o.count[2] + o.id
}

fn main() {
	println(sum())
	println(sum(id: 100))
	println(sum(Options{ id: 200 }))
}
