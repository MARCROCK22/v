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

fn show[T](value T) {
	$for field in T.fields {
		if text := first(field.name) {
			println(text.len)
		} else {
			println('none')
		}
	}
	println(value)
}

fn main() {
	show(Settings{}.width)
	show(Settings{})
}
