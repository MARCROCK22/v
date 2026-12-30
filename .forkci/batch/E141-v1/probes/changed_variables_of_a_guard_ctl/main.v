struct Settings {
	width int
	name  string
}

fn find(name string) ?(int, string) {
	if name == 'name' {
		return none
	}
	return name.len, name.to_upper()
}

fn main() {
	for name in ['width', 'name'] {
		if mut count, mut text := find(name) {
			count += 1
			text += '!'
			println('${count} ${text}')
		}
	}
}
