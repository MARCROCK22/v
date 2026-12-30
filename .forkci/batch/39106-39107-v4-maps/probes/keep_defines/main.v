enum Color {
	red
	green
}

const a = 5
const b = a + 1
const c = 'text'
const d = true
const e = Color.green
const f = 1.5
const g = `x`
const h = u8(3) << 2
const i = (a + 2) * 3
const j = [1, 2, 3]!
const k = sizeof(int)
const l = -a
const m = 'a' + 'b'
const n = a > 3 && d

fn main() {
	println('${a} ${b} ${c} ${d} ${e} ${f} ${g} ${h} ${i} ${j} ${k} ${l} ${m} ${n}')
}
