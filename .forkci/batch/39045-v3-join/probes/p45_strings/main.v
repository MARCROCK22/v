fn main() {
	mut names := ['a', 'b']
	for mut s in names {
		old, more := s, '!'
		s = '${s}${more}'
		println('${old} ${s}')
	}
	println(names)
	mut words := ['x'.repeat(3), 'y'.repeat(3)]
	for mut w in words {
		old, more := w, 'z'.repeat(2)
		w = '${w}${more}'
		println('${old} ${w}')
	}
	println(words)
	mut m := {
		'k': [1]
	}
	for k, mut v in m {
		old, key := v, k
		v << 2
		println('${key} ${old} ${v}')
	}
}
