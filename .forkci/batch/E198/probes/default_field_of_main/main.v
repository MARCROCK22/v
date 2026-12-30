import shapes

struct Own {
	row shapes.Row
	id  int
}

fn main() {
	o := Own{
		id: 1
	}
	println(o.row.same[1])
	println(o.row.count[2])
	p := &Own{}
	println(p.row.count[1])
}
