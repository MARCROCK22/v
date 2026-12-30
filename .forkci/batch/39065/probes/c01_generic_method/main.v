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

struct Job {}

fn (j Job) change[T](x T) {
	limits.size = 3
	println(x)
}

fn main() {
	Job{}.change(1)
	Job{}.change('a')
}
