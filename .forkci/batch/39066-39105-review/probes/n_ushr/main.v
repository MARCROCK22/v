const a = i8(-1)
const b = i16(-1)
const r0 = int(a >>> 1)
const r1 = int(b >>> 4)
const r2 = int(a >>> 0)

fn main() {
	la := i8(-1)
	lb := i16(-1)
	f0 := int(la >>> 1)
	println('${r0} ${f0}')
	f1 := int(lb >>> 4)
	println('${r1} ${f1}')
	f2 := int(la >>> 0)
	println('${r2} ${f2}')
}
