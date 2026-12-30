fn same(value string) string {
	return value
}

struct Item {
	run fn (string) string = same
}

fn up(value string) string {
	return value.to_upper()
}

struct First {
	item Item
}

struct Second {
	item Item
}

type Either = First | Second

fn main() {
	e := Either(First{
		item: Item{
			run: up
		}
	})
	println(e.item.run('x'))
}
