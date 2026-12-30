import one
import two

struct Item {
	label int = 40
}

fn main() {
	a := one.Holder[Item]{}
	b := two.Holder[one.Item]{}
	println(a.last(Item{}, Item{41}).label + 1)
	println(a.last(two.Item{}).label)
	println(b.last(one.Item{}, b.item).label)
	println(a.describe(Item{}))
	println(b.describe(two.Item{}, two.Item{}))
	println(one.own())
	println(two.own())
}
