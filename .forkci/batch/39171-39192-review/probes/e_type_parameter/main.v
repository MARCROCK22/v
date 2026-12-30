const n = 3

struct P {
mut:
	list [n -1]int
}

fn total(list [n -1]int) int {
	return list[0] + list[1]
}

fn main() {
	mut p := P{}
	p.list[1] = 4
	println(total(p.list))
}
