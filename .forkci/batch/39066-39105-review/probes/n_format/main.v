const a = u8(200)
const r0 = '${a + a:08b}'
const r1 = '${int(a + a):d}'

fn main() {
	la := u8(200)
	f0 := '${la + la:08b}'
	println('${r0} ${f0}')
	f1 := '${int(la + la):d}'
	println('${r1} ${f1}')
}
