struct Settings {
	width int
	name  string
}

fn pair(name string) (int, string) {
	return name.len, name.to_upper()
}

fn main() {
	for name in ['width', 'name'] {
		if count, _ := pair(name) {
			println(count)
		}
	}
}
