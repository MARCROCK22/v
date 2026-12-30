import shapes

fn main() {
	o := shapes.Own{
		name: 'b'
		id:   1
	}
	println(o.name)
	println(o.same[1])
	println(o.count[2])
	println(shapes.Own{}.same[0])
}
