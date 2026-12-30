struct MyError {
	Error
	number int
}

fn (e MyError) msg() string {
	return 'my'
}

fn run(x IError) {
	if x is MyError {
		println(x.number)
	}
	println(x.msg())
}

fn main() {
	run(IError(MyError{ number: 7 }))
}
