type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn edit_val(mut m map[string]Id) {
	m['b'] = Id(2)
	println(m)
	println('${m}')
	println(m.str())
}

fn edit_key(mut m map[Id]string) {
	m[Id(2)] = 'b'
	println(m)
	println('${m}')
	println(m.str())
}

fn main() {
	mut mv := {
		'a': Id(1)
	}
	edit_val(mut mv)
	mut mk := {
		Id(1): 'a'
	}
	edit_key(mut mk)
}
