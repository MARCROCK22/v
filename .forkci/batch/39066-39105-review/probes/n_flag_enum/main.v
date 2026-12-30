@[flag]
enum Perm as u8 {
	x
	y
}

const a = Perm.x
const r0 = int(~a & Perm.y)
const r1 = int(a | Perm.y)

fn main() {
	la := Perm.x
	f0 := int(~la & Perm.y)
	println('${r0} ${f0}')
	f1 := int(la | Perm.y)
	println('${r1} ${f1}')
}
