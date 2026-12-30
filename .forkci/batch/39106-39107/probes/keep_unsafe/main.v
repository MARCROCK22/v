const a = unsafe { 5 }
const b = unsafe { unsafe { 6 } }
const c = unsafe { 'x' + 'y' }
const d = unsafe { [1, 2].map(it + 1) }
const e = unsafe { nil }

fn main() {
	println('${a} ${b} ${c} ${d} ${e == unsafe { nil }}')
}
