const ch = u8(`a`)
const r0 = int(ch + 200)
const r1 = int(`a` + 200)
const r2 = int(u8(`z`) - ch)

fn main() {
	lch := u8(`a`)
	f0 := int(lch + 200)
	println('${r0} ${f0}')
	f1 := int(`a` + 200)
	println('${r1} ${f1}')
	f2 := int(u8(`z`) - lch)
	println('${r2} ${f2}')
}
