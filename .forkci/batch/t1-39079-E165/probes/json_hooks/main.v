import json2

type Id = int

fn (i Id) to_json() string {
	return '"id-${int(i)}"'
}

enum Color {
	red
	blue
}

fn (c Color) to_json() string {
	return if c == .red { '"R"' } else { '"B"' }
}

struct Item {
	id    Id
	color Color
}

fn main() {
	println(json2.encode(Item{ id: 3, color: .blue }))
}
