const a = u8(200)
const r0 = u128(a + a) + 1
const r1 = usize(a + a)
const r2 = isize(a + a)
const r3 = f64(a + a) / 2
const r4 = f32(~a)

fn main() {
	la := u8(200)
	f0 := u128(la + la) + 1
	println('${r0} ${f0}')
	f1 := usize(la + la)
	println('${r1} ${f1}')
	f2 := isize(la + la)
	println('${r2} ${f2}')
	f3 := f64(la + la) / 2
	println('${r3} ${f3}')
	f4 := f32(~la)
	println('${r4} ${f4}')
}
