const names = {
	'k': 'b'
}

fn yes() bool {
	return true
}

const x = if yes() {
	mut text := 'a'
	text += names['z'] or { '-' }
	text += names['k'] or { '-' }
	text
} else {
	''
}

fn main() {
	println(x)
}
