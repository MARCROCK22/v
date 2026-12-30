module config

pub struct Settings {
	width int
	name  string
}

fn pair(name string) (int, string) {
	return name.len, name.to_upper()
}

fn find(name string) ?(int, string) {
	if name == 'name' {
		return none
	}
	return name.len, name.to_upper()
}

pub fn show(value Settings) {
	$for field in Settings.fields {
		mut count, text := pair(field.name)
		count += 1
		println('${count} ${text.len}')
		if _, name := find('height') {
			println(name.len)
		}
	}
	println(value.str().len > 0)
}
