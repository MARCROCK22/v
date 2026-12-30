fn word(n int) ?string {
	if n % 2 == 0 {
		return 'w${n}'
	}
	return none
}

fn value() string {
	mut text := ''
	for i in 0 .. 4 {
		text += word(i) or { '-' }
	}
	return text
}

fn main() {
	println(value())
}
