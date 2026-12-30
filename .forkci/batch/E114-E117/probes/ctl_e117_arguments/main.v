import knowns

fn main() {
	fixed := [knowns.Item{1}, knowns.Item{2}]!
	println(knowns.sum(fixed[..]))
	println(knowns.sum([knowns.Item{3}]))
	println(knowns.count(knowns.Item{1}, knowns.Item{2}))
	mut item := knowns.Item{4}
	knowns.grow(mut item)
	println(item.n)
	println(knowns.or_zero(item))
	println(knowns.or_zero(none))
}
