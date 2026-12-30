struct Settings {
	width int
	name  string
}

fn pair(name string) (int, string) {
	return name.len, name.to_upper()
}

fn main() {
	for name in ['width', 'name'] {
		count, text := pair(name)
		show_it := fn [count, text] () {
			println('${count + 1} ${text.len}')
		}
		show_it()
	}
}
