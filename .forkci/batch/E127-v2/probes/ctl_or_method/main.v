fn text(ok bool) !string {
	if !ok {
		return error('no')
	}
	return 'text'
}

fn main() {
	x := text(false) or {
		println('failed')
		'other'
	}
		.to_upper()
	println(x)
}
