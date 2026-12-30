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

fn two() (int, int) {
	return 7, 8
}

fn (a Bank) == (b Bank) bool {
	mut left := Slots{a.slots.list.clone()}
	mut n := 0
	left[1], n = two()
	return left.list[0] + left.list[1] + n == b.slots.list[0] + 15
}

fn main() {
	println(Bank{Slots{[1, 2]}} in [Bank{Slots{[1, 2]}}])
	println(Bank{Slots{[1, 2]}} in [Bank{Slots{[4, 2]}}])
}
