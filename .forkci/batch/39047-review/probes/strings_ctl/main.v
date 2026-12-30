fn run[T](_ T) {
	mut s := $zero(string)
	println(s.len)
	s += 'a'
	println(s + 'b')
	println($zero(string) + 'c')
	println('[${$zero(string)}]')
	list := [$zero(string), 'd']
	println(list)
}

fn main() {
	run(1)
}
