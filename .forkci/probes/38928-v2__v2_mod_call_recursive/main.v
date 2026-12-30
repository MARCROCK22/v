import shapes

fn main() {
	j := shapes.Item{}.j
	if j is shapes.Obj {
		println(j.n)
		println(j.list.len)
	}
}
