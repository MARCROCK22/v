fn main() {
	a := 12
	b := 3
	p := &b
	println(a / *p)
	println(a - *p)
	println(a * *p)
	println(a % *p)
	println(a & *p)
	println(a / *p * *p)
	println(a - -*p)
}
