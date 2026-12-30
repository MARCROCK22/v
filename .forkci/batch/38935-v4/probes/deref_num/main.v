fn main() {
	n := [1, 2]
	m := {
		'k': 3
	}
	p := &n
	q := &m
	println((*p).str())
	println((*q).str())
	println('${*p} ${*q}')
}
