struct Failure {
	Error
}

fn (f Failure) msg() string {
	return 'own failure'
}

fn fail() !int {
	return Failure{}
}

fn main() {
	n := fail() or { panic(err) }
	println(n)
}
