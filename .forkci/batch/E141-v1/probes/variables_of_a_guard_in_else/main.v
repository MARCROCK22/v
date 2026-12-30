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
	$for field in Settings.fields {
		if count, _ := find(field.name) {
			println('${count + 1} ${text.len}')
		} else {
			println(text.len)
		}
	}
}
