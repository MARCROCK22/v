struct Settings {
	width int
	name  string
}

fn main() {
	for name in ['width', 'name'] {
		mut count, text := match name {
			'name' { 1, 'a' }
			else { 2, 'bc' }
		}
		count += 1
		println('${count} ${text.len}')
	}
}
