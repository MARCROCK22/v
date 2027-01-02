type Id1 = int

fn (i Id1) str() string {
	return 'A(${int(i)})'
}

type Id2 = int

fn (i Id2) str() string {
	return 'B(${int(i)})'
}

fn list_of[T](x T) []T {
	return [x, x]
}

fn map_of[T](x T) map[string]T {
	return {
		'k': x
	}
}

fn show_all[T](x T) string {
	a := list_of(x)
	m := map_of(x)
	return '${list_of(x)} ${a} ${map_of(x)} ${m}'
}

fn main() {
	println(show_all(Id1(1)))
	println(show_all(Id2(2)))
	println(show_all(3))
}
