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

struct Bank {
	slots Slots
}

fn (a Bank) == (b Bank) bool {
	mut left := Slots{a.slots.list.clone()}
	left[1] = 7
	return left.list[0] == b.slots.list[0]
}

fn main() {
	println(Bank{Slots{[1, 2]}} in [Bank{Slots{[1, 2]}}])
	println(Bank{Slots{[1, 2]}} in [Bank{Slots{[4, 2]}}])
}
