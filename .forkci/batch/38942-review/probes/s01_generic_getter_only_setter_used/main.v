fn show[T](value T) string {
	return 'v${value}'
}

struct Slots {
mut:
	list []int
}

fn (slots Slots) [] (i int) int {
	return show(slots.list[i]).len
}

fn (mut slots Slots) []= (i int, value int) {
	slots.list[i] = value
}

fn store[T](mut x T) {
	x[0] = 5
}

fn main() {
	mut x := Slots{[1, 2]}
	store(mut x)
	println(x.list)
}
