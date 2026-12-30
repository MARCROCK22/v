import shapes

fn main() {
	item := $zero(shapes.Item)
	println(item.n)
	mut p := $new(shapes.Item)
	p.n++
	println(p.n)
	println($zero(shapes.Color))
	println(int($zero(shapes.Id)))
	mut names := $zero(shapes.Names)
	names << 'x'
	println(names.len)
	println(($zero(shapes.Value) as int) + 1)
	println(shapes.kind($zero(shapes.Value)))
	mut v := $zero(shapes.Value)
	v = 'text'
	println(v is string)
	println(typeof($zero(shapes.Item)).name)
	list := [$zero(shapes.Item)]
	println(list.len)
}
