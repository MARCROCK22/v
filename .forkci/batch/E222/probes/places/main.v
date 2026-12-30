const n = 70000

struct Size {
	area int = n * n
}

fn area() int {
	return n * n
}

fn show(value int) {
	println(value)
}

fn main() {
	show(n * n)
	println(area())
	println(Size{}.area)
	println([n * n, 1])
	println('${n * n}')
	println(n * n > 0)
	mut total := 1
	total += n * n
	println(total)
	if n * n == 4900000000 {
		println('equal')
	}
}
