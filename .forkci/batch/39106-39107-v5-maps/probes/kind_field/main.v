struct Holder {
	items map[string]int
}

const table = Holder{
	items: {
		'k': 3
	}
}
const x = table.items['k']
const found = if yes() { table.items['k'] } else { table.items['k'] }

fn yes() bool {
	return true
}

fn main() {
	println(x)
	println(found)
}
