module main

import cfg

fn main() {
	println('0 ${cfg.flags & 4 == 4}')
	println('1 ${cfg.flags & 2 == 2}')
	println('2 ${cfg.flags & (1 | 4) == 5}')
	println('3 ${cfg.flags & 1 << 2 == 4}')
	println('4 ${cfg.hex & 0xf0 != 0}')
	println('5 ${cfg.minus & 0xff == 251}')
	println('6 ${cfg.size << 1 == 10}')
	println('7 ${cfg.size << 1 == 11}')
	println('8 ${1 << cfg.size == 32}')
	println('9 ${cfg.minus >> 1 == -3}')
	println('10 ${cfg.size >>> 1 == 2}')
	println('11 ${cfg.size ** 2 == 25}')
	println('12 ${2 ** cfg.size - 1 == 31}')
	println('13 ${cfg.size ** 2 != 25}')
	println('14 ${~cfg.size == -6}')
	println('15 ${~cfg.minus == 4}')
	println('16 ${~cfg.size == 6}')
	println('17 ${cfg.big * 1000 == 1000000000}')
	println('18 ${cfg.size & 4 in [3, 4]}')
	println('19 ${cfg.on && cfg.flags & 1 == 1}')
}
