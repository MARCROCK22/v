type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

const saved = [Id(1)]

fn main() {
	x := [Id(1), Id(2)]
	println([Id(1), Id(2)])
	println('${[Id(1), Id(2)]}')
	println('${x} ${saved}')
	println("${{'k': Id(1)}}")
	println({'k': Id(1)})
	println({'k': Id(1)}.str())
	println([Id(1)]!)
}
