module ids

pub type Id = rune

pub fn (i Id) str() string {
	return 'r ${rune(i)}'
}

pub fn show() {
	x := Id(`c`)
	println(x)
	println('${x}')
}
