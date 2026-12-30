import shapes

struct Own {
	shapes.Row
	id int
}

fn main() {
	o := Own{
		name: 'b'
		id:   1
	}
	println(o.name)
	println(o.same[1])
	println(o.count[2])
}
