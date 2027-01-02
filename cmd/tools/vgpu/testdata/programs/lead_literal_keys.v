fn names(types []u8) string {
	all := {
		u8(0x7f): 'i32'
		0x7e:     'i64'
		0x7d:     'f32'
	}
	return types.map(all[it] or { '0x${it:x}' }).join(', ')
}

fn main() {
	println(names([u8(0x7f), 0x7d, 1]))
	flags := {
		i16(0): true
		4:      false
	}
	println(flags.len)
	sizes := {
		u16(2): 20
		3:      30
	}
	mut sum := 0
	for k, v in sizes {
		sum += int(k) * v
	}
	println(sum)
	println(u16(2) in sizes)
}
