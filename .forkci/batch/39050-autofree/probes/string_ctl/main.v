fn main() {
	s := 'abc'
	i := 5
	println(s[i] or { `x` })
	println(s[i - 4] or { `x` })
}
