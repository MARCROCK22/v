struct Settings {
	width ?int
	depth ?int
}

fn main() {
	settings := Settings{
		width: 4
	}
	$for field in Settings.fields {
		value := settings.$(field.name)
		if width := value {
			println('${field.name} ${width + 1}')
		} else {
			println('${field.name} none')
		}
	}
}
