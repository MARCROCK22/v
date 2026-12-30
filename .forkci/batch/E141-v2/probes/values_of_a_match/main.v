struct Settings {
	width int
	name  string
}

fn main() {
	$for field in Settings.fields {
		mut count, text := match field.name {
			'name' { 1, 'a' }
			else { 2, 'bc' }
		}
		count += 1
		println('${count} ${text.len}')
	}
}
