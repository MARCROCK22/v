struct MyError {
	Error
	number int
}

fn (e MyError) msg() string {
	return 'my'
}

const e = IError(MyError{
	number: 7
})

fn run() {
	match e {
		MyError { println(e.number) }
		else { println('else') }
	}
}

fn main() {
	run()
}
