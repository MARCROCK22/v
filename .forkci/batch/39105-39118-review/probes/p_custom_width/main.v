const a = u12(4000)
const b = i7(60)

fn show(name string, length int, constant int, function int) {
	if length == constant && length == function {
		println('${name}: ${length}')
	} else {
		println('${name}: length ${length}, constant ${constant}, function ${function}')
	}
}

const k0 = a + u12(200)

fn f0() int {
	return int(a + u12(200))
}

const k1 = int(b + i7(10)) + 100

fn f1() int {
	return int(int(b + i7(10)) + 100)
}

fn main() {
	show('u12', [k0]u8{}.len, int(k0), f0())
	show('i7', [k1]u8{}.len, int(k1), f1())
}
