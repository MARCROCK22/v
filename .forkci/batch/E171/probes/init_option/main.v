const size = 2

struct Box[T] {
	value T
}

fn make(ok bool) ?[size]Box[int] {
	if !ok {
		return none
	}
	return [size]Box[int]{init: Box[int]{index}}
}

fn main() {
	a := make(true) or { return }
	println(a[1].value)
	if _ := make(false) {
		println('wrong')
	} else {
		println('none')
	}
}
