struct Settings {
	width int
	name  string
}

fn pair(name string) (int, string) {
	return name.len, name.to_upper()
}

fn main() {
	$for field in Settings.fields {
		count, text := pair(field.name)
		show_it := fn [count, text] () {
			println('${count + 1} ${text.len}')
		}
		show_it()
	}
}
