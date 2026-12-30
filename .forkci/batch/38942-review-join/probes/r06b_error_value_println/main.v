fn show[T](value T) string {
	return 'v${value}'
}

struct MyErr {
	Error
	n int
}

fn (e MyErr) msg() string {
	return show(e.n)
}

fn fail() !int {
	return MyErr{
		n: 1
	}
}

fn main() {
	x := fail() or {
		println(err)
		0
	}
	println(x)
}
