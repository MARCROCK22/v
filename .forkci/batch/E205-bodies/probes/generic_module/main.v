import shapes

fn main() {
	println(shapes.wait_for(shapes.start(1)))
	t := shapes.start_items('a')
	items := t.wait()
	println(items.len)
	println(items[0].n)
	println(shapes.wait_for(shapes.start_items(2))[1].n)
}
