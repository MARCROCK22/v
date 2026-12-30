import shop

fn made(value string) string {
	return value + '?'
}

struct Item {
	text string = made('main')
}

struct Outer {
	thing shop.Thing
}

fn main() {
	o := Outer{}
	if o.thing is shop.Item {
		println(o.thing.text)
	}
}
