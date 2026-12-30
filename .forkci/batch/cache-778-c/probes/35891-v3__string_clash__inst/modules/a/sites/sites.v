module sites

import a.shape

fn gen[T](v T) {
	println(v)
	println(shape.contains('w'))
	println(shape.reverse())
	println(shape.len)
	println('<' + shape.to_upper() + '>')
}

pub fn run() {
	println(shape.contains('w'))
	println(shape.starts_with('o'))
	println(shape.ends_with('n'))
	println(shape.index('w'))
	println(shape.split('w'))
	println(shape.replace('o', 'x'))
	println(shape.trim('o'))
	println(shape.all_after('o'))
	println(shape.to_upper())
	println(shape.trim_space())
	println(shape.substr(0, 1))
	println(shape.int())
	println(shape.reverse())
	println(shape.len)
	println(shape.len + 1)
	println('${shape.len} ${shape.reverse()}')
	gen(1)
	gen('s')
}
