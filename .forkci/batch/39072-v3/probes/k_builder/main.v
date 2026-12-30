import strings

fn main() {
	mut sb := strings.new_builder(10)
	sb.write_string('ab')
	println(sb.last() + 1)
	println(int(sb.first()) + 1)
	println(sb.last_n(1) + '!')
	println(sb.clone().len + 1)
	println(sb.str() + '!')
}
