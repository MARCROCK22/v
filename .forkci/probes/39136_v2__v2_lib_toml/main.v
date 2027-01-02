import toml

type Any = int

fn (a Any) str() string {
	return 'main ${int(a)}'
}

fn main() {
	doc := toml.parse_text('a = 1\nb = "two"\nc = [3, 4]')!
	println(doc.value('a').int())
	println(doc.value('b').string())
	println(doc.value('c').array().len)
	println(Any(4))
}
