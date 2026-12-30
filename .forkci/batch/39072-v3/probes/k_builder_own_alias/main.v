import strings

type Builder = []u8

fn main() {
	b := Builder([u8(1), 2])
	println(b.last() + 1)
	println(b.clone().len + 1)
	println(b.str() + '!')
	mut sb := strings.new_builder(10)
	sb.write_string('ab')
	println(sb.str() + '!')
}
