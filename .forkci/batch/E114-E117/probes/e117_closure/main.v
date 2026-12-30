import unknowns

fn main() {
	limit := 1
	items := unknowns.each([unknowns.Item{1}, unknowns.Item{2}], fn [limit] (item unknowns.Item) ?unknowns.Item {
		if item.n > limit {
			return unknowns.Item{item.n * 10}
		}
		return none
	})
	println(items.len)
	println(items[0].n)
	println(items.map(it.n))
	println(items.filter(it.n > 100).len)
}
