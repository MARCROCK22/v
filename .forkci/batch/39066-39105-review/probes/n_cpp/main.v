const a = u8(200)
const r0 = u64(a + a)
const r1 = int(~a)

fn main() {
	la := u8(200)
	f0 := u64(la + la)
	println('${r0} ${f0}')
	f1 := int(~la)
	println('${r1} ${f1}')
}
