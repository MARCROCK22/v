import other


fn main() {
	b := other.box()
	println('${b.opt}')
	if m := b.opt {
		println('${m} ${m.str()}')
	}
}
