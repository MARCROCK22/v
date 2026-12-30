fn work(round int) {
	text := 'r${round}'
	for k in 0 .. 5 {
		cb := fn [text, k] () int {
			return text.len + k
		}
		assert cb() > 0
	}
}

fn main() {
	for round in 0 .. 20 {
		work(round)
	}
	println('ok')
}
