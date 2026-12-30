import shapes


fn main() {
	i := shapes.In{}
	println(i.a[0] is shapes.Circle)
	println(i.a[1] is shapes.Circle)
}
