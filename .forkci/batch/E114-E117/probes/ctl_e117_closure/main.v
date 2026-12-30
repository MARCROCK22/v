import knowns

fn main() {
	limit := 1
	items := knowns.each([knowns.Item{1}, knowns.Item{2}], fn [limit] (item knowns.Item) ?knowns.Item {
		if item.n > limit {
			return knowns.Item{item.n * 10}
		}
		return none
	})
	println(items.len)
	println(items[0].n)
	println(items.map(it.n))
	println(items.filter(it.n > 100).len)
}
