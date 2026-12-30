type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn show(x &Id) {
	println(*x)
	println('${*x}')
}

fn main() {
	x := Id(7)
	show(&x)
}
