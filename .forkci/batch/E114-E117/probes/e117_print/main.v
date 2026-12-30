import unknowns

fn number(v unknowns.Value) int {
	return match v {
		unknowns.Item { v.n }
		int { v }
	}
}

fn main() {
	item := unknowns.Item{1}
	println('${item.n} ${item}'.len > 5)
	println(unknowns.Level.high)
	println('${unknowns.Level.low}')
	println(int(unknowns.Count(3)) + 1)
	println([unknowns.Level.low, .high])
	println(number(unknowns.Item{5}))
	println(number(6))
	mut shown := ?unknowns.Item(none)
	println(shown == none)
	shown = item
	println((shown or { return }).n)
}
