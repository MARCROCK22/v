struct Settings {
	width int
	name  string
}

fn pair(name string) (int, string) {
	return name.len, name.to_upper()
}

fn main() {
	$for field in Settings.fields {
		mut count, _ := pair(field.name)
		count = 'text'
		println(count)
	}
}
