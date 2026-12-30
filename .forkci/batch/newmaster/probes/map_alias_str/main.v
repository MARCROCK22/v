type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn main() {
	m := {
		'k': Id(2)
	}
	println(m)
	println('${m}')
	println(m.str())
}
