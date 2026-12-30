type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Num = int

fn (n Num) str() string {
	return 'Num(${int(n)})'
}

fn wrap[T](x T) []T {
	return [x]
}

fn dict[T](x T) map[string]T {
	return {
		'k': x
	}
}

fn show[T](x T) {
	println(wrap(x))
	y := dict(x)
	println(y)
	println('${[wrap(x)]}')
}

fn main() {
	show(1)
	show(Id(2))
	show(Num(3))
	show(4)
}
