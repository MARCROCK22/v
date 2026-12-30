struct Limits {
mut:
	size int
}

const limits = Limits{}
const sides = [1, 2]

fn f[T](x T) {
	limits.size = 3
	sides << 3
	println(x)
}

fn main() {
	f(1)
	println(limits.size)
	println(sides)
}
