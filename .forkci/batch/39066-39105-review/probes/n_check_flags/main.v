const a = u8(100)
const r0 = int(a + a)
const r1 = int(a * 2)

fn main() {
	la := u8(100)
	f0 := int(la + la)
	println('${r0} ${f0}')
	f1 := int(la * 2)
	println('${r1} ${f1}')
}
