import other


fn main() {
	b := other.box()
	println('${b.list} ${b.list.str()} ${b.list[0]}')
}
