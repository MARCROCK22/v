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

struct Bank {
	slots Slots
}

fn (a Bank) == (b Bank) bool {
	mut left := Slots{a.slots.list.clone()}
	left[0], left[1] = left[1], left[0]
	return left.list[1] == b.slots.list[0]
}

fn main() {
	println(Bank{Slots{[1, 2]}} in [Bank{Slots{[1, 2]}}])
	println(Bank{Slots{[1, 2]}} in [Bank{Slots{[4, 2]}}])
}
