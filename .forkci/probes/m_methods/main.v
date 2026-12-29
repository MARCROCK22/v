type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn list() []Id {
	return [Id(1), Id(2)]
}

fn glist[T](a T, b T) []T {
	return [a, b]
}

fn main() {
	x := list()
	println(x.filter(it == 1))
	println(list().filter(it == 1))
	println(glist(Id(1), Id(2)).filter(it == 1))
	println(x.map(it.str()))
	println(list().map(it.str()))
	println(glist(Id(1), Id(2)).map(it.str()))
	println(x.map('${it}'))
	println(list().map('${it}'))
	println(glist(Id(1), Id(2)).map('${it}'))
	println(x.map(it))
	println(list().map(it))
	println(glist(Id(1), Id(2)).map(it))
	println(x.reverse())
	println(list().reverse())
	println(glist(Id(1), Id(2)).reverse())
	println(x.sorted())
	println(list().sorted())
	println(glist(Id(1), Id(2)).sorted())
	println(x.clone())
	println(list().clone())
	println(glist(Id(1), Id(2)).clone())
	println(x.first())
	println(list().first())
	println(glist(Id(1), Id(2)).first())
	println(x.map([it]))
	println(list().map([it]))
	println(glist(Id(1), Id(2)).map([it]))
	println(x.filter(it.str() == 'Id(1)'))
	println(list().filter(it.str() == 'Id(1)'))
	println(glist(Id(1), Id(2)).filter(it.str() == 'Id(1)'))
	println(x.any(it.str() == 'Id(1)'))
	println(list().any(it.str() == 'Id(1)'))
	println(glist(Id(1), Id(2)).any(it.str() == 'Id(1)'))
	println(x.filter(it == 1).map(it.str()))
	println(list().filter(it == 1).map(it.str()))
	println(glist(Id(1), Id(2)).filter(it == 1).map(it.str()))
	println(x.map(it).filter(it == 1))
	println(list().map(it).filter(it == 1))
	println(glist(Id(1), Id(2)).map(it).filter(it == 1))
	println(x.repeat(1))
	println(list().repeat(1))
	println(glist(Id(1), Id(2)).repeat(1))
	y := x.filter(it == 1)
	println(y)
	z := x.map(it)
	println(z)
}
