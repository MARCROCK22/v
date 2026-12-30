import shapes


fn main() {
	j := shapes.HasJson{}.j
	if j is shapes.Obj {
		println(j.name)
		println(j.items.len)
	}
	t := shapes.HasTree{}.t
	println(t is []shapes.Tree)
}
