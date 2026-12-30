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

fn f[T](x T) {
	mut limits := Limits{}
	limits.size = 3
	mut sides := []T{}
	sides << x
	println(limits.size)
	println(sides)
}

fn main() {
	f(1)
	f('a')
}
