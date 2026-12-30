struct Limits {
mut:
	size  int
	sides []int
}

fn (mut l Limits) grow() {
	l.size++
}

fn enlarge(mut l Limits) {
	l.size++
}

const limits = Limits{
	sides: [1, 2]
}
const sides = [1, 2]
const names = {
	'a': 1
}
const size = int(3)

struct Box[T] {
	v T
}

fn (b Box[T]) change() {
	limits.size = 3
	println(b.v)
}

fn main() {
	Box[int]{}.change()
	Box[string]{}.change()
}
