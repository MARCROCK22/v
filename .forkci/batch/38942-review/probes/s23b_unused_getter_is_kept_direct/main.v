struct Slots {
mut:
	list []int
}

fn (slots Slots) [] (i int) int {
	return slots.list[i]
}

fn (mut slots Slots) []= (i int, value int) {
	slots.list[i] = value
}

fn main() {
	mut x := Slots{[1, 2]}
	x[0] = 5
	println(x.list)
}
