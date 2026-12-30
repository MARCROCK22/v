struct Price {
	cents int
}

fn (a Price) + (b Price) Price {
	return Price{a.cents + b.cents}
}

fn add[T](mut list []T, value T) {
	list[0] += value
}

fn main() {
	mut list := [Price{1}]
	add(mut list, Price{2})
	println(list[0].cents)
}
