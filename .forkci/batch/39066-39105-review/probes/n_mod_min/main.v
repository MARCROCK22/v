const a = i8(-128)
const b = i8(-1)
const r0 = int(a % b)

fn main() {
	la := i8(-128)
	lb := i8(-1)
	f0 := int(la % lb)
	println('${r0} ${f0}')
}
