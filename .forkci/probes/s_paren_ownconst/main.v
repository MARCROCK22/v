module main

import m

const cc = m.Conf{
	n: 1
	sub: m.Sub{2}
}
const arr = [5]

fn main() {
	println((cc).n)
	println((cc).sub.x)
	println((arr)[0])
}
