import other


fn main() {
	b := other.box()
	println('${b.items}'.replace('\n', ' '))
	println(b.items.str().replace('\n', ' '))
}
