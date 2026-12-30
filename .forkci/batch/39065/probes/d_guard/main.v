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

fn make() ?Limits {
	return Limits{}
}

fn f[T](x T) {
	if mut limits := make() {
		limits.size = 3
		println(limits.size)
	}
	println(x)
}

fn main() {
	f(1)
}
