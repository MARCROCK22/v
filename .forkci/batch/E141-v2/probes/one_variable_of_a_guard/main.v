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
	$for field in Settings.fields {
		if text := first(field.name) {
			println(text.len)
		} else {
			println('none')
		}
	}
}
