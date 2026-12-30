interface Any {}

fn main() {
	s := Any(1)
	if s is int {
		println(s)
		println('${s}')
		println(s.str())
	}
}
