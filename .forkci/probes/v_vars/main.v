type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

struct Box {
	list []Id
	by   map[string]Id
	keys map[Id]string
	opt  ?Id
	fix  [2]Id
}

fn main() {
	a := [Id(1)]
	b := [[Id(1)], [Id(2)]]
	c := [Id(1), Id(2)]!
	d := {'k': Id(3)}
	e := {'k': [Id(3)]}
	f := {Id(4): 'v'}
	g := ?Id(5)
	h := ?[]Id([Id(6)])
	println('a ${a}')
	println('b ${b}')
	println('b0 ${b[0]}')
	println('c ${c}')
	println('d ${d}')
	println('e ${e}')
	println('ek ${e['k']}')
	println('f ${f}')
	println('g ${g}')
	println('h ${h}')
	box := Box{list: a, by: d, keys: f, opt: g, fix: c}
	println('l ${box.list}')
	println('m ${box.by}')
	println('n ${box.keys}')
	println('o ${box.opt}')
	println('p ${box.fix}')
	println(box)
}
