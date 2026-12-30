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

fn inner[T](x T) {
	sides[0] = 3
	println(x)
}

fn outer[T](x T) {
	inner(x)
}

fn main() {
	outer(1)
}
