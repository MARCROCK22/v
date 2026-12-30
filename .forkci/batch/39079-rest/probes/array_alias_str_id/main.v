type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Ids = []int

fn (i Ids) str() string {
	return '${i.len} ids'
}

fn main() {
	x := [Id(1)]
	println(x)
	println('${x}')
	println(x.str())
}
