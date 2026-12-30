struct Item {
mut:
	n int = 2
}

struct Holder[T] {
	x T
}

fn (h Holder[T]) item_n() int {
	item := $zero(Item)
	return item.n
}

fn n_of(item Item) int {
	return item.n
}

fn make_item[T](_ T) Item {
	return $zero(Item)
}

fn places[T](x T) int {
	mut sum := n_of($zero(Item))
	list := [$zero(Item), $zero(Item)]
	sum += list[1].n
	mut item := $zero(Item)
	item = $zero(Item)
	item.n = 10
	sum += item.n
	inner := fn () int {
		v := $zero(Item)
		return v.n
	}
	sum += inner()
	_ = x
	return sum
}

fn main() {
	println(Holder[string]{'a'}.item_n())
	println(make_item('a').n)
	println(places('a'))
}
