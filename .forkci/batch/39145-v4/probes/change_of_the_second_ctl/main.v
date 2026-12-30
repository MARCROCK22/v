struct Settings {
	width int
	name  string
}

fn pair(name string) (int, string) {
	return name.len, name.to_upper()
}

fn main() {
	for name in ['width', 'name'] {
		count, mut text := pair(name)
		text += '!'
		println('${count} ${text}')
	}
}
