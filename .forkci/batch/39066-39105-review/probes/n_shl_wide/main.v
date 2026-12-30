const a = u8(1)
const b = i16(1)
const r0 = int(a << 7)
const r1 = int(a << 9)
const r2 = int(b << 15)
const r3 = int(b << 16)

fn main() {
	la := u8(1)
	lb := i16(1)
	f0 := int(la << 7)
	println('${r0} ${f0}')
	f1 := int(la << 9)
	println('${r1} ${f1}')
	f2 := int(lb << 15)
	println('${r2} ${f2}')
	f3 := int(lb << 16)
	println('${r3} ${f3}')
}
