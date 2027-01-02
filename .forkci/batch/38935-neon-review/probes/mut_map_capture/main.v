type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn main() {
	mut m := {
		'a': Id(1)
	}
	add := fn [mut m] () string {
		m['b'] = Id(2)
		return '${m} | ${m.str()}'
	}
	println(add())
	mut mk := {
		Id(1): 'a'
	}
	add_key := fn [mut mk] () string {
		mk[Id(2)] = 'b'
		return '${mk} | ${mk.str()}'
	}
	println(add_key())
}
