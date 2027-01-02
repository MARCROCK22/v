import pkg.sub

fn ids() []sub.Id {
	return [sub.Id(1), sub.Id(2)]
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
	println('${list_of(sub.Id(3))}')
	println('${list_of[sub.Id](4)}')
	println('${map_of(sub.Id(5))}')
	println(both(sub.Id(6)))
}
