type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn main() {
	tags := [Tag('t')]
	p := &tags
	println('${p}')
	println(p.str())
	ids := [Id(1)]
	q := &ids
	println('${q}')
	println(q.str())
}
