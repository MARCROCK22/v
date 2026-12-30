const a = u8(200)
const r0 = a + a > 200
const r1 = a + a == 144
const r2 = ~a < 56
const r3 = if a + a > 200 { 'big' } else { 'small' }

fn main() {
	la := u8(200)
	f0 := la + la > 200
	println('${r0} ${f0}')
	f1 := la + la == 144
	println('${r1} ${f1}')
	f2 := ~la < 56
	println('${r2} ${f2}')
	f3 := if la + la > 200 { 'big' } else { 'small' }
	println('${r3} ${f3}')
}
