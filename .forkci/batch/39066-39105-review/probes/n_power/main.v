const a = u8(16)
const r0 = int(a ** 2)
const r1 = int(a ** 1) + 1

fn main() {
	la := u8(16)
	f0 := int(la ** 2)
	println('${r0} ${f0}')
	f1 := int(la ** 1) + 1
	println('${r1} ${f1}')
}
