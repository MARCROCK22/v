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

fn (mut slots Slots) bump() {
	slots[0] += 1
}

fn (a Bank) == (b Bank) bool {
	mut left := Slots{a.slots.list.clone()}
	left.bump()
	return left.list[0] == b.slots.list[0] + 1
}

fn main() {
	println(Bank{Slots{[1, 2]}} in [Bank{Slots{[1, 2]}}])
	println(Bank{Slots{[1, 2]}} in [Bank{Slots{[4, 2]}}])
}
