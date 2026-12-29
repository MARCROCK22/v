fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}

fn (c Command) run() string {
	return show(1)
}

fn main() {
	$match @OS {
		'windows' { println(show(7)) }
		$else { println(show(8)) }
	}
}
