import other

fn f() ! {
	return error('plain')
}

fn main() {
	other.touch()
	f() or {
		if err is MessageError {
			println('message ${err.msg()}')
		}
	}
}
