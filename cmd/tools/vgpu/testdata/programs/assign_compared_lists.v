type Num = int | string

enum Op {
	load
	store
	ret
}

fn main() {
	a := [Num(1), 'x']
	println(a == [Num(1), 'x'])
	println(a != [Num(2), 'x'])
	f := [Op.load, .ret]!
	println(f == [.load, .ret]!)
	o := [[Op.load], [Op.ret]]
	println(o == [[Op.load], [.ret]])
	println(o[0] == [.load] && o[1] != [.store])
	m := {
		'a': [Op.load]
	}
	println(m['a'] == [.load])
}
