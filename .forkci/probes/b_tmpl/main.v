fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}

fn (c Command) run() string {
	return show(1)
}

fn page() string {
	c := Command{}
	return $tmpl('t.txt')
}
fn main() {
	print(page())
}
