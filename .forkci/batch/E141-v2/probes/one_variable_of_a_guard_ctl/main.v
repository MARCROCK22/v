struct Settings {
	width int
	name  string
}

fn first(name string) ?string {
	if name == 'name' {
		return none
	}
	return name[..1]
}

fn main() {
	for name in ['width', 'name'] {
		if text := first(name) {
			println(text.len)
		} else {
			println('none')
		}
	}
}
