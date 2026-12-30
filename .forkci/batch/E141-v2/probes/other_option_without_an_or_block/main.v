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
	$for field in Settings.fields {
		_, _ := find(field.name)
		println(field.name)
	}
}
