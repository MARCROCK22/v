type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Value = int | []Id

fn mut_opt_guard(mut opt ?[]Id) string {
	if mut list := opt {
		list << Id(2)
		return '${list} | ${list.str()}'
	}
	return ''
}

fn map_index_guard[T](m map[string][]T) string {
	if list := m['k'] {
		return '${list}'
	}
	return ''
}

fn unwrap_and_narrow(v ?[]Id, s ?Value) string {
	mut a := ''
	if v != none {
		a = '${v}'
	}
	mut b := ''
	if s != none {
		if s is []Id {
			b = '${s}'
		}
	}
	return '${a} | ${b}'
}

fn main() {
	mut opt := ?[]Id([Id(1)])
	println(mut_opt_guard(mut opt))
	println(map_index_guard({
		'k': [7]
	}))
	println(map_index_guard({
		'k': [Id(7)]
	}))
	println(unwrap_and_narrow([Id(3)], Value([Id(4)])))
}
