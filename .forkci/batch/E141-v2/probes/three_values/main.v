struct Settings {
	width int
	name  string
}

fn three(name string) (int, string, []int) {
	return name.len, name, [name.len]
}

fn main() {
	$for field in Settings.fields {
		count, text, mut list := three(field.name)
		list << count + 1
		println('${text.len} ${list}')
	}
}
