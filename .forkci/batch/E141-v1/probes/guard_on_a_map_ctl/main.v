struct Settings {
	width int
	name  string
}

fn main() {
	counts := {
		'width': 5
	}
	for name in ['width', 'name'] {
		if count := counts[name] {
			println(count + 1)
		} else {
			println('none')
		}
	}
}
