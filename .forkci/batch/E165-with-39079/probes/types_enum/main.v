import show

enum Color {
	red
	blue
}

fn (c Color) str() string {
	return if c == .red { 'R' } else { 'B' }
}

fn main() {
	println(show.text(Color.red))
	println(show.list(Color.blue))
}
