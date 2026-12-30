const names = {
	'k': 'b'
}

fn value() string {
	mut text := 'a'
	text += names['z'] or { '-' }
	text += names['k'] or { '-' }
	return text
}

fn main() {
	println(value())
}
