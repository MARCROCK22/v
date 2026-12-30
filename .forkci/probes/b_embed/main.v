import other

struct MyErr {
	Error
	n int
}

fn (e MyErr) msg() string {
	return 'mine ${e.n}'
}

fn fail() ! {
	return MyErr{
		n: 4
	}
}

fn main() {
	other.touch()
	fail() or { println('${err.msg()} ${err.code()}') }
}
