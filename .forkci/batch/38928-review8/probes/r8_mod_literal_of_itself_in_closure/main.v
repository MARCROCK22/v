import m

fn main() {
	json := m.Item{}.json
	if json is m.List {
		println(json.sizes)
		inner := json.make()
		if inner is m.List {
			println(inner.sizes)
		}
	}
}
