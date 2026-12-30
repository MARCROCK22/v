import strings

fn fill(mut b strings.Builder) string {
	b.write_string('abc')
	return b.str()
}

fn main() {
	mut b := strings.new_builder(10)
	println(fill(mut b))
}
