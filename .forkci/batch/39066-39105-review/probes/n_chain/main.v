const a = u8(200)
const r0 = u64((a + a) * a)
const r1 = u64((a + a) * a / 3)
const r2 = u64(a + a + a + a)
const r3 = u64(a - a - a)
const r4 = u64((a + a) % 100) + 1

fn main() {
	la := u8(200)
	f0 := u64((la + la) * la)
	println('${r0} ${f0}')
	f1 := u64((la + la) * la / 3)
	println('${r1} ${f1}')
	f2 := u64(la + la + la + la)
	println('${r2} ${f2}')
	f3 := u64(la - la - la)
	println('${r3} ${f3}')
	f4 := u64((la + la) % 100) + 1
	println('${r4} ${f4}')
}
