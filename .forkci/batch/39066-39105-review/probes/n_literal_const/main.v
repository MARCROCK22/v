const a = u8(200)
const big = 1000
const small = 100
const r0 = u64(a + big)
const r1 = u64(a + small)

fn main() {
	la := u8(200)
	f0 := u64(la + big)
	println('${r0} ${f0}')
	f1 := u64(la + small)
	println('${r1} ${f1}')
}
