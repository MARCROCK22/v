import unknowns

fn main() {
	fixed := [unknowns.Item{1}, unknowns.Item{2}]!
	println(unknowns.sum(fixed[..]))
	println(unknowns.sum([unknowns.Item{3}]))
	println(unknowns.count(unknowns.Item{1}, unknowns.Item{2}))
	mut item := unknowns.Item{4}
	unknowns.grow(mut item)
	println(item.n)
	println(unknowns.or_zero(item))
	println(unknowns.or_zero(none))
}
