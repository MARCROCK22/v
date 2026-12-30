struct Settings {
	width int
}

fn (s Settings) first() (int, string) {
	return s.width, 'first'
}

fn (s Settings) second() (int, string) {
	return s.width + 1, 'second'
}

fn main() {
	settings := Settings{
		width: 4
	}
	$for method in Settings.methods {
		mut count, text := settings.$method()
		count += 1
		println('${method.name} ${count} ${text.len}')
	}
}
