struct Settings {
	width ?int
	name  ?string
}

fn show[T](value T) {
	$for field in T.fields {
		if found := value.$(field.name) {
			println('${field.name} ${found}')
		} else {
			println('${field.name} none')
		}
	}
}

fn main() {
	show(Settings{
		width: 4
	})
	show(Settings{
		name: 'a'
	})
}
