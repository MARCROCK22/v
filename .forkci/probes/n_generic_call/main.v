module main

import re

fn conv[T](x T) string {
	return 'own ${x}'
}

fn word() string {
	return 'fn'
}

fn main() {
	println(re.use())
	println(conv[int](3))
	println(conv('s'))
	println(word())
	w := word
	println(w())
	println([1, 2].map(conv(it)))
}
