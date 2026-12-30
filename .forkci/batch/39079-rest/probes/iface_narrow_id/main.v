type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

interface Any {}

fn main() {
	s := Any(Id(1))
	if s is Id {
		println(s)
		println('${s}')
		println(s.str())
	}
}
