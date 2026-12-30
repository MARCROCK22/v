struct Settings {
	width int
	name  string
}

fn pair(name string) (int, string) {
	return name.len, name.to_upper()
}

fn main() {
	$for field in Settings.fields {
		count, mut text := pair(field.name)
		text += '!'
		println('${count} ${text}')
	}
}
