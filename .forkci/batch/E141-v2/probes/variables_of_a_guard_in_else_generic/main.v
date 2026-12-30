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
	text := 'outer'
	$for field in T.fields {
		if count, _ := find(field.name) {
			println('${count + 1} ${text.len}')
		} else {
			println(text.len)
		}
	}
	println(value)
}

fn main() {
	show(Settings{}.width)
	show(Settings{})
}
