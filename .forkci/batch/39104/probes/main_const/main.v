import items as stock

const items = ['b', 'a']

struct Config {
	n int = items.first().len
}

fn main() {
	println(Config{}.n)
	println(stock.size())
}
