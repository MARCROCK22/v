module ids

pub type Id = f64

pub fn (i Id) str() string {
	return '${f64(i)}%'
}

pub fn show() {
	x := Id(1.5)
	println(x)
	println('${x}')
}
