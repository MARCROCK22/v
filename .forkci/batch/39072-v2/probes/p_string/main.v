fn main() {
	mut a := ['a', 'b']
	println(a.last() + 'c')
	println(a.last().len + 1)
	println(a.first().to_upper() + a.last())
	println(a.join('+') + '!')
}
