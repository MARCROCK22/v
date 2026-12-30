const a = i8(-128)
const b = i8(-1)
const c = i16(-32768)
const d = i16(-1)
const r0 = int(a / b)
const r1 = i64(c / d)
const r2 = int(a / b) + 1

fn main() {
	la := i8(-128)
	lb := i8(-1)
	lc := i16(-32768)
	ld := i16(-1)
	f0 := int(la / lb)
	println('${r0} ${f0}')
	f1 := i64(lc / ld)
	println('${r1} ${f1}')
	f2 := int(la / lb) + 1
	println('${r2} ${f2}')
}
