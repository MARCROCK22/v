struct Settings {
	width int
	name  string
}

fn pair(name string) (int, string) {
	return name.len, name.to_upper()
}

fn main() {
	for name in ['width', 'name'] {
		mut count, _ := pair(name)
		count = 'text'
		println(count)
	}
}
