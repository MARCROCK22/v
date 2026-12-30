fn check(line string, length int, constant int) int {
	if length == constant {
		return 0
	}
	println('line ${line}: different')
	return 1
}

const c1 = ((`0` - `z`) >>> 1) // #1
const k1 = int((c1 + 0)) % 4999 + 5000 // #1
const k2 = int((~c1)) % 4999 + 5000 // #2
const c2 = ((`0` - `z`) >>> 4) // #3
const k3 = int((c2 + 0)) % 4999 + 5000 // #3
const k4 = int((~c2)) % 4999 + 5000 // #4
const c3 = ((`0` - `z`) >>> 15) // #5
const k5 = int((c3 + 0)) % 4999 + 5000 // #5
const k6 = int((~c3)) % 4999 + 5000 // #6
const c4 = ((`0` - `z`) >>> 20) // #7
const k7 = int((c4 + 0)) % 4999 + 5000 // #7
const k8 = int((~c4)) % 4999 + 5000 // #8
const c5 = ((`0` - `z`) >>> 31) // #9
const k9 = int((c5 + 0)) % 4999 + 5000 // #9
const k10 = int((~c5)) % 4999 + 5000 // #10
const c6 = ((`A` - `a`) >>> 1) // #11
const k11 = int((c6 + 0)) % 4999 + 5000 // #11
const k12 = int((~c6)) % 4999 + 5000 // #12
const c7 = ((`A` - `a`) >>> 4) // #13
const k13 = int((c7 + 0)) % 4999 + 5000 // #13
const k14 = int((~c7)) % 4999 + 5000 // #14
const c8 = ((`A` - `a`) >>> 15) // #15
const k15 = int((c8 + 0)) % 4999 + 5000 // #15
const k16 = int((~c8)) % 4999 + 5000 // #16
const c9 = ((`A` - `a`) >>> 20) // #17
const k17 = int((c9 + 0)) % 4999 + 5000 // #17
const k18 = int((~c9)) % 4999 + 5000 // #18
const c10 = ((`A` - `a`) >>> 31) // #19
const k19 = int((c10 + 0)) % 4999 + 5000 // #19
const k20 = int((~c10)) % 4999 + 5000 // #20
const c11 = ((`a` - `b`) >>> 1) // #21
const k21 = int((c11 + 0)) % 4999 + 5000 // #21
const k22 = int((~c11)) % 4999 + 5000 // #22
const c12 = ((`a` - `b`) >>> 4) // #23
const k23 = int((c12 + 0)) % 4999 + 5000 // #23
const k24 = int((~c12)) % 4999 + 5000 // #24
const c13 = ((`a` - `b`) >>> 15) // #25
const k25 = int((c13 + 0)) % 4999 + 5000 // #25
const k26 = int((~c13)) % 4999 + 5000 // #26
const c14 = ((`a` - `b`) >>> 20) // #27
const k27 = int((c14 + 0)) % 4999 + 5000 // #27
const k28 = int((~c14)) % 4999 + 5000 // #28
const c15 = ((`a` - `b`) >>> 31) // #29
const k29 = int((c15 + 0)) % 4999 + 5000 // #29
const k30 = int((~c15)) % 4999 + 5000 // #30
const c16 = ((`z` - `a`) >>> 1) // #31
const k31 = int((c16 + 0)) % 4999 + 5000 // #31
const k32 = int((~c16)) % 4999 + 5000 // #32
const c17 = ((`z` - `a`) >>> 4) // #33
const k33 = int((c17 + 0)) % 4999 + 5000 // #33
const k34 = int((~c17)) % 4999 + 5000 // #34
const c18 = ((`z` - `a`) >>> 15) // #35
const k35 = int((c18 + 0)) % 4999 + 5000 // #35
const k36 = int((~c18)) % 4999 + 5000 // #36
const c19 = ((`z` - `a`) >>> 20) // #37
const k37 = int((c19 + 0)) % 4999 + 5000 // #37
const k38 = int((~c19)) % 4999 + 5000 // #38
const c20 = ((`z` - `a`) >>> 31) // #39
const k39 = int((c20 + 0)) % 4999 + 5000 // #39
const k40 = int((~c20)) % 4999 + 5000 // #40
const c21 = (~`a`) // #41
const k41 = int((c21 >>> 1)) % 4999 + 5000 // #41
const k42 = int((c21 >>> 2)) % 4999 + 5000 // #42
const k43 = int((c21 >>> 9)) % 4999 + 5000 // #43
const k44 = int((c21 >>> 30)) % 4999 + 5000 // #44

fn main() {
	mut bad := 0
	bad += check('1', [k1]u8{}.len, int(k1)) // #1
	bad += check('2', [k2]u8{}.len, int(k2)) // #2
	bad += check('3', [k3]u8{}.len, int(k3)) // #3
	bad += check('4', [k4]u8{}.len, int(k4)) // #4
	bad += check('5', [k5]u8{}.len, int(k5)) // #5
	bad += check('6', [k6]u8{}.len, int(k6)) // #6
	bad += check('7', [k7]u8{}.len, int(k7)) // #7
	bad += check('8', [k8]u8{}.len, int(k8)) // #8
	bad += check('9', [k9]u8{}.len, int(k9)) // #9
	bad += check('10', [k10]u8{}.len, int(k10)) // #10
	bad += check('11', [k11]u8{}.len, int(k11)) // #11
	bad += check('12', [k12]u8{}.len, int(k12)) // #12
	bad += check('13', [k13]u8{}.len, int(k13)) // #13
	bad += check('14', [k14]u8{}.len, int(k14)) // #14
	bad += check('15', [k15]u8{}.len, int(k15)) // #15
	bad += check('16', [k16]u8{}.len, int(k16)) // #16
	bad += check('17', [k17]u8{}.len, int(k17)) // #17
	bad += check('18', [k18]u8{}.len, int(k18)) // #18
	bad += check('19', [k19]u8{}.len, int(k19)) // #19
	bad += check('20', [k20]u8{}.len, int(k20)) // #20
	bad += check('21', [k21]u8{}.len, int(k21)) // #21
	bad += check('22', [k22]u8{}.len, int(k22)) // #22
	bad += check('23', [k23]u8{}.len, int(k23)) // #23
	bad += check('24', [k24]u8{}.len, int(k24)) // #24
	bad += check('25', [k25]u8{}.len, int(k25)) // #25
	bad += check('26', [k26]u8{}.len, int(k26)) // #26
	bad += check('27', [k27]u8{}.len, int(k27)) // #27
	bad += check('28', [k28]u8{}.len, int(k28)) // #28
	bad += check('29', [k29]u8{}.len, int(k29)) // #29
	bad += check('30', [k30]u8{}.len, int(k30)) // #30
	bad += check('31', [k31]u8{}.len, int(k31)) // #31
	bad += check('32', [k32]u8{}.len, int(k32)) // #32
	bad += check('33', [k33]u8{}.len, int(k33)) // #33
	bad += check('34', [k34]u8{}.len, int(k34)) // #34
	bad += check('35', [k35]u8{}.len, int(k35)) // #35
	bad += check('36', [k36]u8{}.len, int(k36)) // #36
	bad += check('37', [k37]u8{}.len, int(k37)) // #37
	bad += check('38', [k38]u8{}.len, int(k38)) // #38
	bad += check('39', [k39]u8{}.len, int(k39)) // #39
	bad += check('40', [k40]u8{}.len, int(k40)) // #40
	bad += check('41', [k41]u8{}.len, int(k41)) // #41
	bad += check('42', [k42]u8{}.len, int(k42)) // #42
	bad += check('43', [k43]u8{}.len, int(k43)) // #43
	bad += check('44', [k44]u8{}.len, int(k44)) // #44
	println('different: ${bad}')
}
