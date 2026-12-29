import other { Error }

fn show(e Error) string {
	return match e {
		string { 'string <${e}>' }
		int { 'int ${e}' }
	}
}

fn main() {
	println(show(Error{}))
	println(show(Error(3)))
	mut e := Error('x')
	e = Error{}
	println(e is string)
	e = 5
	println(show(e))
	for x in [Error{}, Error(1)] {
		println(show(x))
	}
}
