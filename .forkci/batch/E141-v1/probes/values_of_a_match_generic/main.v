struct Settings {
	width int
	name  string
}

fn show[T](value T) {
	$for field in T.fields {
		mut count, text := match field.name {
			'name' { 1, 'a' }
			else { 2, 'bc' }
		}
		count += 1
		println('${count} ${text.len}')
	}
	println(value)
}

fn main() {
	show(Settings{}.width)
	show(Settings{})
}
