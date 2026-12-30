struct Settings {
	width int
	name  string
}

fn show[T](value T) {
	counts := {
		'width': 5
	}
	$for field in T.fields {
		if count := counts[field.name] {
			println(count + 1)
		} else {
			println('none')
		}
	}
	println(value)
}

fn main() {
	show(Settings{}.width)
	show(Settings{})
}
