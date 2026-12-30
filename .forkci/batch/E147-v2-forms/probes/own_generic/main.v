module main

const size = 5
const doubled = size * 2
const level = u8(5)
const on = true

fn kind[T]() string {
	$if T is int && level == 5 {
		return 'int'
	} $else $if T is string && doubled == 11 {
		return 'wrong'
	} $else {
		return 'else'
	}
}

fn main() {
	println(kind[int]())
	println(kind[string]())
}
