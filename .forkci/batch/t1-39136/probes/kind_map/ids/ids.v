module ids

pub type Id = map[string]int

pub fn (i Id) str() string {
	return '${i.len} rows'
}

pub fn show() {
	x := Id({
		'a': 1
	})
	println(x)
	println('${x}')
}
