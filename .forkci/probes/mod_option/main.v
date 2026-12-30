import shapes


fn main() {
	if s := shapes.Opt1{}.shape {
		println(s.name())
	} else {
		println('none')
	}
	if i := shapes.Opt2{}.item {
		println(i.shape.name())
	} else {
		println('none')
	}
	println(shapes.Opt3{}.shape == none)
}
