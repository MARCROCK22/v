import shapes


fn main() {
	println(shapes.HasOpt{}.o is shapes.Nothing)
	println(shapes.GenOpt[int]{}.o is shapes.Nothing)
}
