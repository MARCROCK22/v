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

fn show[T](value T) {
	$for field in T.fields {
		if mut count, mut text := find(field.name) {
			count += 1
			text += '!'
			println('${count} ${text}')
		}
	}
	println(value)
}

fn main() {
	show(Settings{}.width)
	show(Settings{})
}
