struct Settings {
	width int
	name  string
}

fn main() {
	counts := {
		'width': 5
	}
	$for field in Settings.fields {
		if count := counts[field.name] {
			println(count + 1)
		} else {
			println('none')
		}
	}
}
