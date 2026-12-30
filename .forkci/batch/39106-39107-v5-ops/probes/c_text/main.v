fn word(n int) ?string {
	if n % 2 == 0 {
		return 'w${n}'
	}
	return none
}

fn yes() bool {
	return true
}

const x = if yes() {
	mut text := ''
	for i in 0 .. 4 {
		text += word(i) or { '-' }
	}
	text
} else {
	''
}

fn main() {
	println(x)
}
