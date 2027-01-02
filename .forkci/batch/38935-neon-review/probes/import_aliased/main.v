import other as o

fn ids() []o.Id {
	return [o.Id(1), o.Id(2)]
}

fn list_of[T](x T) []T {
	return [x, x]
}

fn map_of[T](x T) map[string]T {
	return {
		'k': x
	}
}

fn both[T](x T) string {
	a := list_of(x)
	return '${list_of(x)} ${a} ${map_of(x)}'
}

fn main() {
	println(ids())
	println('${ids()}')
	println(ids().str())
	println('${ids().reverse()}')
	println('${list_of(o.Id(3))}')
	println('${list_of[o.Id](4)}')
	println('${map_of(o.Id(5))}')
	println(both(o.Id(6)))
}
