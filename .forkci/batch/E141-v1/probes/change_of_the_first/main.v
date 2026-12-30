struct Settings {
	width int
	name  string
}

fn pair(name string) (int, string) {
	return name.len, name.to_upper()
}

fn main() {
	$for field in Settings.fields {
		mut count, text := pair(field.name)
		count += 1
		println('${count} ${text}')
	}
}
