enum Color {
	red
	green
}

type Id = int

@[description: 'enum']
fn Color.standard() Color {
	return .green
}

@[description: 'alias']
fn Id.next(value int) Id {
	return Id(value + 1)
}

fn show[T](x T) {
	$for item in Color.standard.attributes {
		println('${item.arg}')
	}
	$for item in Id.next.attributes {
		println(item.arg)
	}
	println(x)
}

fn main() {
	show(1)
	println(Color.standard())
	println(Id.next(4))
}
