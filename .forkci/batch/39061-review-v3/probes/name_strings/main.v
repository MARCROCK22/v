import strings
import near

fn main() {
	mut b := strings.new_builder(8)
	b.write_string('b')
	println('${b.str()} ${near.count()}')
}
