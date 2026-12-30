type Any = string | u64

const a = u8(200)
const r0 = [u64(a + a), u64(~a)]
const r1 = {'k': u64(a + a)}
const r2 = Any(u64(a + a))

fn main() {
	la := u8(200)
	f0 := [u64(la + la), u64(~la)]
	println('${r0} ${f0}')
	f1 := {'k': u64(la + la)}
	println('${r1} ${f1}')
	f2 := Any(u64(la + la))
	println('${r2} ${f2}')
}
