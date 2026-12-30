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
		if count, text := find(name) {
			println('${count + 1} ${text}')
		} else {
			println('none')
		}
	}
}
