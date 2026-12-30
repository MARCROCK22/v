fn show[T](_ T) {
	mut s := $zero(string)
	s += 'a'
	println(s + 'b')
	println($zero(string) + 'c')
	println('c' + $zero(string))
	println($zero(string) == '')
	println('a' != $zero(string))
}

fn main() {
	show(1)
}
