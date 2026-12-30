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

fn two() (int, int) {
	return 7, 8
}

fn main() {
	mut x := Slots{[1, 2]}
	mut n := 0
	x[0], n = two()
	println(x.list)
	println(n)
}
