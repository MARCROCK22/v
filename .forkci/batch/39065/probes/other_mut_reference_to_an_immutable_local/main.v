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
	l := Limits{}
	mut r := &l
	r.size = 3
	println(l.size)
	println(x)
}

fn main() {
	f(1)
}
