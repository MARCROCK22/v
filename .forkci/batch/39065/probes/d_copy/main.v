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
	mut l := limits
	l.size = 3
	mut s := sides.clone()
	s << 3
	println(l.size)
	println(s)
	println(x)
}

fn main() {
	f(1)
	println(limits.size)
	println(sides)
}
