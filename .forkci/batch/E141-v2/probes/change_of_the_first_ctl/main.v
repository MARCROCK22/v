struct Settings {
	width int
	name  string
}

fn pair(name string) (int, string) {
	return name.len, name.to_upper()
}

fn main() {
	for name in ['width', 'name'] {
		mut count, text := pair(name)
		count += 1
		println('${count} ${text}')
	}
}
