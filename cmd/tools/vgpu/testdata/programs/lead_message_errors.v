struct RangeError {
	MessageError
}

struct InputError {
	MessageError
	input string
}

fn (e InputError) code() int {
	return 40 + e.input.len
}

fn check(n int) !int {
	if n < 0 {
		return &RangeError{
			msg: 'negative ${n}'
		}
	}
	if n == 0 {
		return RangeError{
			msg:  'zero'
			code: 7
		}
	}
	if n > 9 {
		return InputError{
			msg:   'large'
			input: '${n}'
		}
	}
	return n
}

fn forward(n int) !int {
	return check(n)! + 1
}

fn main() {
	for n in [-3, 0, 5, 100] {
		v := forward(n) or {
			println('${err.msg()} ${err.code()}')
			println(err)
			if err is InputError {
				println(err.input)
			}
			continue
		}
		println(v)
	}
}
