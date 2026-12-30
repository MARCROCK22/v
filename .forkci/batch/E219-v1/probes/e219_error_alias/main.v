type Failure = Error

struct MyError {
	Failure
}

fn (e MyError) msg() string {
	return 'mine'
}

fn fail() !int {
	return MyError{}
}

fn main() {
	fail() or {
		println(err.msg())
		println(err.code())
	}
}
