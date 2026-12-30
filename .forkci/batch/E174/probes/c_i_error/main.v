struct MyError {
	Error
	number int
}

fn (e MyError) msg() string {
	return 'my'
}

const x = IError(MyError{ number: 7 })

fn run() {
	if x is MyError {
		println(x.number)
	}
	println(x.msg())
}

fn main() {
	run()
}
