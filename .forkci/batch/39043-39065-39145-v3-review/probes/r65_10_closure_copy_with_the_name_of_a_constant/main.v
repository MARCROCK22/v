struct Limits {
mut:
	size int
}

const limits = Limits{
	size: 1
}

fn run[T](x T) int {
	mut limits := 1
	next := fn [mut limits] () int {
		limits++
		return limits
	}
	println(x)
	return next()
}

fn main() {
	println(run('a'))
	println(limits.size)
}
