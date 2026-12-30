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

fn f[T](mut limits T) {
	limits.size = 3
	limits.sides << 4
}

fn main() {
	mut l := Limits{}
	f(mut l)
	println(l.size)
	println(l.sides)
}
