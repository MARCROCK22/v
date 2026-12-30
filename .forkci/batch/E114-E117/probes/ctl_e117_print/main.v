import knowns

fn number(v knowns.Value) int {
	return match v {
		knowns.Item { v.n }
		int { v }
	}
}

fn main() {
	item := knowns.Item{1}
	println('${item.n} ${item}'.len > 5)
	println(knowns.Level.high)
	println('${knowns.Level.low}')
	println(int(knowns.Count(3)) + 1)
	println([knowns.Level.low, .high])
	println(number(knowns.Item{5}))
	println(number(6))
	mut shown := ?knowns.Item(none)
	println(shown == none)
	shown = item
	println((shown or { return }).n)
}
