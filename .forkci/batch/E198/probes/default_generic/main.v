import shapes

fn main() {
	b := shapes.Box[string]{
		value: 'a'
	}
	println(b.value)
	println(b.same[1])
	println(b.count[2])
}
