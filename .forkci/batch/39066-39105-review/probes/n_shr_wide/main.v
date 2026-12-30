const a = i8(-64)
const b = u8(255)
const r0 = int(a >> 10)
const r1 = int(b >> 10)
const r2 = int(a >> 2)

fn main() {
	la := i8(-64)
	lb := u8(255)
	f0 := int(la >> 10)
	println('${r0} ${f0}')
	f1 := int(lb >> 10)
	println('${r1} ${f1}')
	f2 := int(la >> 2)
	println('${r2} ${f2}')
}
