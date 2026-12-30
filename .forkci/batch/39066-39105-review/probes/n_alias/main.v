type Small = i8
type One = u8
type Two = One

const a = Small(100)
const b = Two(200)
const r0 = int(a + a)
const r1 = int(b * b)

fn main() {
	la := Small(100)
	lb := Two(200)
	f0 := int(la + la)
	println('${r0} ${f0}')
	f1 := int(lb * lb)
	println('${r1} ${f1}')
}
