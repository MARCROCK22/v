fn main() {
	mut s := 'a'
	s += $zero(string)
	println(s + $zero(string))
	println($zero(string) + s)
	println(s == $zero(string))
}
