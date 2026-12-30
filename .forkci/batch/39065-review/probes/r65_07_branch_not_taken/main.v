struct Limits {
mut:
	size int
}

const limits = Limits{
	size: 1
}

fn grow[T](x T) {
	$if T is string {
		limits.size = 3
	} $else {
		println(x)
	}
}

fn main() {
	grow(1)
	println(limits.size)
}
