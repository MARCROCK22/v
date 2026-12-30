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
	text := 'outer'
	for name in ['width', 'name'] {
		if count, _ := find(name) {
			println('${count + 1} ${text.len}')
		} else {
			println(text.len)
		}
	}
}
