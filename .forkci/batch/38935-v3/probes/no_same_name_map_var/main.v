import other


fn main() {
	b := other.box()
	m := b.by_name
	println('${m} ${m.str()}')
}
