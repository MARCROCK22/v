fn f[T](value T) {
	struct Local {
	mut:
		n int
	}

	mut local := Local{}
	local.n = 3
	println(local.n)
	println(value)
}

fn main() {
	f(1)
}
