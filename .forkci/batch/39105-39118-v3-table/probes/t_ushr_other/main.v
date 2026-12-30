struct Counter {
mut:
	lengths   int
	functions int
}

fn (mut c Counter) check(name string, constant int, by_name int, in_text int, stored int, stored_length int) {
	if constant == by_name && constant == in_text && stored == stored_length {
		return
	}
	c.lengths++
	if c.lengths < 8 {
		println('${name}: constant ${constant}, lengths ${by_name} ${in_text}, stored ${stored}, its length ${stored_length}')
	}
}

fn (mut c Counter) compare(name string, constant int, function int) {
	if constant == function {
		return
	}
	c.functions++
	if c.functions < 8 {
		eprintln('function: ${name}: constant ${constant}, function ${function}')
	}
}

const i8_a = i8(-100)
const i8_b = i8(127)
const u8_a = u8(200)
const u8_b = u8(7)
const i16_a = i16(-32000)
const i16_b = i16(30)
const u16_a = u16(65200)
const u16_b = u16(8384)
const i32_a = i32(-300)
const i32_b = i32(2147483000)
const u32_a = u32(4294967000)
const u32_b = u32(9)
const i64_a = i64(70000)
const i64_b = i64(-5000000000)
const u64_a = u64(5000000000)
const u64_b = u64(3)
const int_a = int(5)
const int_b = int(-77)
const lit_a = 300
const lit_b = -7
const sum_a = 2 + 3
const sum_b = 40 - 50
const rune_a = rune(97)
const rune_b = rune(9731)
const usize_a = usize(12)
const usize_b = usize(5000000000)
const isize_a = isize(-12)
const isize_b = isize(90)
const char_a = `a`
const char_b = `z`
const size_a = sizeof(u16)
const size_b = sizeof(u64)

const copy0 = rune_a >>> 3 // #0
const size0 = (int(rune_a >>> 3) & 1023) + 1 // #0
const stored0 = (int(copy0) & 1023) + 1 // #0
fn value_0() int { return (int(rune_a >>> 3) & 1023) + 1 } // #0
fn from_copy_0() int { return (int(copy0) & 1023) + 1 } // #0
const copy1 = rune_a >>> u8(5) // #1
const size1 = (int(rune_a >>> u8(5)) & 1023) + 1 // #1
const stored1 = (int(copy1) & 1023) + 1 // #1
fn value_1() int { return (int(rune_a >>> u8(5)) & 1023) + 1 } // #1
fn from_copy_1() int { return (int(copy1) & 1023) + 1 } // #1
const copy2 = rune_a >>> i64(1) // #2
const size2 = (int(rune_a >>> i64(1)) & 1023) + 1 // #2
const stored2 = (int(copy2) & 1023) + 1 // #2
fn value_2() int { return (int(rune_a >>> i64(1)) & 1023) + 1 } // #2
fn from_copy_2() int { return (int(copy2) & 1023) + 1 } // #2
const copy3 = rune_b >>> 3 // #3
const size3 = (int(rune_b >>> 3) & 1023) + 1 // #3
const stored3 = (int(copy3) & 1023) + 1 // #3
fn value_3() int { return (int(rune_b >>> 3) & 1023) + 1 } // #3
fn from_copy_3() int { return (int(copy3) & 1023) + 1 } // #3
const copy4 = rune_b >>> u8(5) // #4
const size4 = (int(rune_b >>> u8(5)) & 1023) + 1 // #4
const stored4 = (int(copy4) & 1023) + 1 // #4
fn value_4() int { return (int(rune_b >>> u8(5)) & 1023) + 1 } // #4
fn from_copy_4() int { return (int(copy4) & 1023) + 1 } // #4
const copy5 = rune_b >>> i64(1) // #5
const size5 = (int(rune_b >>> i64(1)) & 1023) + 1 // #5
const stored5 = (int(copy5) & 1023) + 1 // #5
fn value_5() int { return (int(rune_b >>> i64(1)) & 1023) + 1 } // #5
fn from_copy_5() int { return (int(copy5) & 1023) + 1 } // #5
const copy6 = usize_a >>> 3 // #6
const size6 = (int(usize_a >>> 3) & 1023) + 1 // #6
const stored6 = (int(copy6) & 1023) + 1 // #6
fn value_6() int { return (int(usize_a >>> 3) & 1023) + 1 } // #6
fn from_copy_6() int { return (int(copy6) & 1023) + 1 } // #6
const copy7 = usize_a >>> u8(5) // #7
const size7 = (int(usize_a >>> u8(5)) & 1023) + 1 // #7
const stored7 = (int(copy7) & 1023) + 1 // #7
fn value_7() int { return (int(usize_a >>> u8(5)) & 1023) + 1 } // #7
fn from_copy_7() int { return (int(copy7) & 1023) + 1 } // #7
const copy8 = usize_a >>> i64(1) // #8
const size8 = (int(usize_a >>> i64(1)) & 1023) + 1 // #8
const stored8 = (int(copy8) & 1023) + 1 // #8
fn value_8() int { return (int(usize_a >>> i64(1)) & 1023) + 1 } // #8
fn from_copy_8() int { return (int(copy8) & 1023) + 1 } // #8
const copy9 = usize_b >>> 3 // #9
const size9 = (int(usize_b >>> 3) & 1023) + 1 // #9
const stored9 = (int(copy9) & 1023) + 1 // #9
fn value_9() int { return (int(usize_b >>> 3) & 1023) + 1 } // #9
fn from_copy_9() int { return (int(copy9) & 1023) + 1 } // #9
const copy10 = usize_b >>> u8(5) // #10
const size10 = (int(usize_b >>> u8(5)) & 1023) + 1 // #10
const stored10 = (int(copy10) & 1023) + 1 // #10
fn value_10() int { return (int(usize_b >>> u8(5)) & 1023) + 1 } // #10
fn from_copy_10() int { return (int(copy10) & 1023) + 1 } // #10
const copy11 = usize_b >>> i64(1) // #11
const size11 = (int(usize_b >>> i64(1)) & 1023) + 1 // #11
const stored11 = (int(copy11) & 1023) + 1 // #11
fn value_11() int { return (int(usize_b >>> i64(1)) & 1023) + 1 } // #11
fn from_copy_11() int { return (int(copy11) & 1023) + 1 } // #11
const copy12 = isize_a >>> 3 // #12
const size12 = (int(isize_a >>> 3) & 1023) + 1 // #12
const stored12 = (int(copy12) & 1023) + 1 // #12
fn value_12() int { return (int(isize_a >>> 3) & 1023) + 1 } // #12
fn from_copy_12() int { return (int(copy12) & 1023) + 1 } // #12
const copy13 = isize_a >>> u8(5) // #13
const size13 = (int(isize_a >>> u8(5)) & 1023) + 1 // #13
const stored13 = (int(copy13) & 1023) + 1 // #13
fn value_13() int { return (int(isize_a >>> u8(5)) & 1023) + 1 } // #13
fn from_copy_13() int { return (int(copy13) & 1023) + 1 } // #13
const copy14 = isize_a >>> i64(1) // #14
const size14 = (int(isize_a >>> i64(1)) & 1023) + 1 // #14
const stored14 = (int(copy14) & 1023) + 1 // #14
fn value_14() int { return (int(isize_a >>> i64(1)) & 1023) + 1 } // #14
fn from_copy_14() int { return (int(copy14) & 1023) + 1 } // #14
const copy15 = isize_b >>> 3 // #15
const size15 = (int(isize_b >>> 3) & 1023) + 1 // #15
const stored15 = (int(copy15) & 1023) + 1 // #15
fn value_15() int { return (int(isize_b >>> 3) & 1023) + 1 } // #15
fn from_copy_15() int { return (int(copy15) & 1023) + 1 } // #15
const copy16 = isize_b >>> u8(5) // #16
const size16 = (int(isize_b >>> u8(5)) & 1023) + 1 // #16
const stored16 = (int(copy16) & 1023) + 1 // #16
fn value_16() int { return (int(isize_b >>> u8(5)) & 1023) + 1 } // #16
fn from_copy_16() int { return (int(copy16) & 1023) + 1 } // #16
const copy17 = isize_b >>> i64(1) // #17
const size17 = (int(isize_b >>> i64(1)) & 1023) + 1 // #17
const stored17 = (int(copy17) & 1023) + 1 // #17
fn value_17() int { return (int(isize_b >>> i64(1)) & 1023) + 1 } // #17
fn from_copy_17() int { return (int(copy17) & 1023) + 1 } // #17
const copy18 = char_a >>> 3 // #18
const size18 = (int(char_a >>> 3) & 1023) + 1 // #18
const stored18 = (int(copy18) & 1023) + 1 // #18
fn value_18() int { return (int(char_a >>> 3) & 1023) + 1 } // #18
fn from_copy_18() int { return (int(copy18) & 1023) + 1 } // #18
const copy19 = char_a >>> u8(5) // #19
const size19 = (int(char_a >>> u8(5)) & 1023) + 1 // #19
const stored19 = (int(copy19) & 1023) + 1 // #19
fn value_19() int { return (int(char_a >>> u8(5)) & 1023) + 1 } // #19
fn from_copy_19() int { return (int(copy19) & 1023) + 1 } // #19
const copy20 = char_a >>> i64(1) // #20
const size20 = (int(char_a >>> i64(1)) & 1023) + 1 // #20
const stored20 = (int(copy20) & 1023) + 1 // #20
fn value_20() int { return (int(char_a >>> i64(1)) & 1023) + 1 } // #20
fn from_copy_20() int { return (int(copy20) & 1023) + 1 } // #20
const copy21 = char_b >>> 3 // #21
const size21 = (int(char_b >>> 3) & 1023) + 1 // #21
const stored21 = (int(copy21) & 1023) + 1 // #21
fn value_21() int { return (int(char_b >>> 3) & 1023) + 1 } // #21
fn from_copy_21() int { return (int(copy21) & 1023) + 1 } // #21
const copy22 = char_b >>> u8(5) // #22
const size22 = (int(char_b >>> u8(5)) & 1023) + 1 // #22
const stored22 = (int(copy22) & 1023) + 1 // #22
fn value_22() int { return (int(char_b >>> u8(5)) & 1023) + 1 } // #22
fn from_copy_22() int { return (int(copy22) & 1023) + 1 } // #22
const copy23 = char_b >>> i64(1) // #23
const size23 = (int(char_b >>> i64(1)) & 1023) + 1 // #23
const stored23 = (int(copy23) & 1023) + 1 // #23
fn value_23() int { return (int(char_b >>> i64(1)) & 1023) + 1 } // #23
fn from_copy_23() int { return (int(copy23) & 1023) + 1 } // #23
const copy24 = size_a >>> 3 // #24
const size24 = (int(size_a >>> 3) & 1023) + 1 // #24
const stored24 = (int(copy24) & 1023) + 1 // #24
fn value_24() int { return (int(size_a >>> 3) & 1023) + 1 } // #24
fn from_copy_24() int { return (int(copy24) & 1023) + 1 } // #24
const copy25 = size_a >>> u8(5) // #25
const size25 = (int(size_a >>> u8(5)) & 1023) + 1 // #25
const stored25 = (int(copy25) & 1023) + 1 // #25
fn value_25() int { return (int(size_a >>> u8(5)) & 1023) + 1 } // #25
fn from_copy_25() int { return (int(copy25) & 1023) + 1 } // #25
const copy26 = size_a >>> i64(1) // #26
const size26 = (int(size_a >>> i64(1)) & 1023) + 1 // #26
const stored26 = (int(copy26) & 1023) + 1 // #26
fn value_26() int { return (int(size_a >>> i64(1)) & 1023) + 1 } // #26
fn from_copy_26() int { return (int(copy26) & 1023) + 1 } // #26
const copy27 = size_b >>> 3 // #27
const size27 = (int(size_b >>> 3) & 1023) + 1 // #27
const stored27 = (int(copy27) & 1023) + 1 // #27
fn value_27() int { return (int(size_b >>> 3) & 1023) + 1 } // #27
fn from_copy_27() int { return (int(copy27) & 1023) + 1 } // #27
const copy28 = size_b >>> u8(5) // #28
const size28 = (int(size_b >>> u8(5)) & 1023) + 1 // #28
const stored28 = (int(copy28) & 1023) + 1 // #28
fn value_28() int { return (int(size_b >>> u8(5)) & 1023) + 1 } // #28
fn from_copy_28() int { return (int(copy28) & 1023) + 1 } // #28
const copy29 = size_b >>> i64(1) // #29
const size29 = (int(size_b >>> i64(1)) & 1023) + 1 // #29
const stored29 = (int(copy29) & 1023) + 1 // #29
fn value_29() int { return (int(size_b >>> i64(1)) & 1023) + 1 } // #29
fn from_copy_29() int { return (int(copy29) & 1023) + 1 } // #29

fn part0(mut c Counter) {
	c.check('rune_a >>> 3', size0, [size0]u8{}.len, [(int(rune_a >>> 3) & 1023) + 1]u8{}.len, stored0, [stored0]u8{}.len) // #0
	c.compare('rune_a >>> 3', size0, value_0()) // #0
	c.compare('stored rune_a >>> 3', stored0, from_copy_0()) // #0
	c.check('rune_a >>> u8(5)', size1, [size1]u8{}.len, [(int(rune_a >>> u8(5)) & 1023) + 1]u8{}.len, stored1, [stored1]u8{}.len) // #1
	c.compare('rune_a >>> u8(5)', size1, value_1()) // #1
	c.compare('stored rune_a >>> u8(5)', stored1, from_copy_1()) // #1
	c.check('rune_a >>> i64(1)', size2, [size2]u8{}.len, [(int(rune_a >>> i64(1)) & 1023) + 1]u8{}.len, stored2, [stored2]u8{}.len) // #2
	c.compare('rune_a >>> i64(1)', size2, value_2()) // #2
	c.compare('stored rune_a >>> i64(1)', stored2, from_copy_2()) // #2
	c.check('rune_b >>> 3', size3, [size3]u8{}.len, [(int(rune_b >>> 3) & 1023) + 1]u8{}.len, stored3, [stored3]u8{}.len) // #3
	c.compare('rune_b >>> 3', size3, value_3()) // #3
	c.compare('stored rune_b >>> 3', stored3, from_copy_3()) // #3
	c.check('rune_b >>> u8(5)', size4, [size4]u8{}.len, [(int(rune_b >>> u8(5)) & 1023) + 1]u8{}.len, stored4, [stored4]u8{}.len) // #4
	c.compare('rune_b >>> u8(5)', size4, value_4()) // #4
	c.compare('stored rune_b >>> u8(5)', stored4, from_copy_4()) // #4
	c.check('rune_b >>> i64(1)', size5, [size5]u8{}.len, [(int(rune_b >>> i64(1)) & 1023) + 1]u8{}.len, stored5, [stored5]u8{}.len) // #5
	c.compare('rune_b >>> i64(1)', size5, value_5()) // #5
	c.compare('stored rune_b >>> i64(1)', stored5, from_copy_5()) // #5
	c.check('usize_a >>> 3', size6, [size6]u8{}.len, [(int(usize_a >>> 3) & 1023) + 1]u8{}.len, stored6, [stored6]u8{}.len) // #6
	c.compare('usize_a >>> 3', size6, value_6()) // #6
	c.compare('stored usize_a >>> 3', stored6, from_copy_6()) // #6
	c.check('usize_a >>> u8(5)', size7, [size7]u8{}.len, [(int(usize_a >>> u8(5)) & 1023) + 1]u8{}.len, stored7, [stored7]u8{}.len) // #7
	c.compare('usize_a >>> u8(5)', size7, value_7()) // #7
	c.compare('stored usize_a >>> u8(5)', stored7, from_copy_7()) // #7
	c.check('usize_a >>> i64(1)', size8, [size8]u8{}.len, [(int(usize_a >>> i64(1)) & 1023) + 1]u8{}.len, stored8, [stored8]u8{}.len) // #8
	c.compare('usize_a >>> i64(1)', size8, value_8()) // #8
	c.compare('stored usize_a >>> i64(1)', stored8, from_copy_8()) // #8
	c.check('usize_b >>> 3', size9, [size9]u8{}.len, [(int(usize_b >>> 3) & 1023) + 1]u8{}.len, stored9, [stored9]u8{}.len) // #9
	c.compare('usize_b >>> 3', size9, value_9()) // #9
	c.compare('stored usize_b >>> 3', stored9, from_copy_9()) // #9
	c.check('usize_b >>> u8(5)', size10, [size10]u8{}.len, [(int(usize_b >>> u8(5)) & 1023) + 1]u8{}.len, stored10, [stored10]u8{}.len) // #10
	c.compare('usize_b >>> u8(5)', size10, value_10()) // #10
	c.compare('stored usize_b >>> u8(5)', stored10, from_copy_10()) // #10
	c.check('usize_b >>> i64(1)', size11, [size11]u8{}.len, [(int(usize_b >>> i64(1)) & 1023) + 1]u8{}.len, stored11, [stored11]u8{}.len) // #11
	c.compare('usize_b >>> i64(1)', size11, value_11()) // #11
	c.compare('stored usize_b >>> i64(1)', stored11, from_copy_11()) // #11
	c.check('isize_a >>> 3', size12, [size12]u8{}.len, [(int(isize_a >>> 3) & 1023) + 1]u8{}.len, stored12, [stored12]u8{}.len) // #12
	c.compare('isize_a >>> 3', size12, value_12()) // #12
	c.compare('stored isize_a >>> 3', stored12, from_copy_12()) // #12
	c.check('isize_a >>> u8(5)', size13, [size13]u8{}.len, [(int(isize_a >>> u8(5)) & 1023) + 1]u8{}.len, stored13, [stored13]u8{}.len) // #13
	c.compare('isize_a >>> u8(5)', size13, value_13()) // #13
	c.compare('stored isize_a >>> u8(5)', stored13, from_copy_13()) // #13
	c.check('isize_a >>> i64(1)', size14, [size14]u8{}.len, [(int(isize_a >>> i64(1)) & 1023) + 1]u8{}.len, stored14, [stored14]u8{}.len) // #14
	c.compare('isize_a >>> i64(1)', size14, value_14()) // #14
	c.compare('stored isize_a >>> i64(1)', stored14, from_copy_14()) // #14
	c.check('isize_b >>> 3', size15, [size15]u8{}.len, [(int(isize_b >>> 3) & 1023) + 1]u8{}.len, stored15, [stored15]u8{}.len) // #15
	c.compare('isize_b >>> 3', size15, value_15()) // #15
	c.compare('stored isize_b >>> 3', stored15, from_copy_15()) // #15
	c.check('isize_b >>> u8(5)', size16, [size16]u8{}.len, [(int(isize_b >>> u8(5)) & 1023) + 1]u8{}.len, stored16, [stored16]u8{}.len) // #16
	c.compare('isize_b >>> u8(5)', size16, value_16()) // #16
	c.compare('stored isize_b >>> u8(5)', stored16, from_copy_16()) // #16
	c.check('isize_b >>> i64(1)', size17, [size17]u8{}.len, [(int(isize_b >>> i64(1)) & 1023) + 1]u8{}.len, stored17, [stored17]u8{}.len) // #17
	c.compare('isize_b >>> i64(1)', size17, value_17()) // #17
	c.compare('stored isize_b >>> i64(1)', stored17, from_copy_17()) // #17
	c.check('char_a >>> 3', size18, [size18]u8{}.len, [(int(char_a >>> 3) & 1023) + 1]u8{}.len, stored18, [stored18]u8{}.len) // #18
	c.compare('char_a >>> 3', size18, value_18()) // #18
	c.compare('stored char_a >>> 3', stored18, from_copy_18()) // #18
	c.check('char_a >>> u8(5)', size19, [size19]u8{}.len, [(int(char_a >>> u8(5)) & 1023) + 1]u8{}.len, stored19, [stored19]u8{}.len) // #19
	c.compare('char_a >>> u8(5)', size19, value_19()) // #19
	c.compare('stored char_a >>> u8(5)', stored19, from_copy_19()) // #19
	c.check('char_a >>> i64(1)', size20, [size20]u8{}.len, [(int(char_a >>> i64(1)) & 1023) + 1]u8{}.len, stored20, [stored20]u8{}.len) // #20
	c.compare('char_a >>> i64(1)', size20, value_20()) // #20
	c.compare('stored char_a >>> i64(1)', stored20, from_copy_20()) // #20
	c.check('char_b >>> 3', size21, [size21]u8{}.len, [(int(char_b >>> 3) & 1023) + 1]u8{}.len, stored21, [stored21]u8{}.len) // #21
	c.compare('char_b >>> 3', size21, value_21()) // #21
	c.compare('stored char_b >>> 3', stored21, from_copy_21()) // #21
	c.check('char_b >>> u8(5)', size22, [size22]u8{}.len, [(int(char_b >>> u8(5)) & 1023) + 1]u8{}.len, stored22, [stored22]u8{}.len) // #22
	c.compare('char_b >>> u8(5)', size22, value_22()) // #22
	c.compare('stored char_b >>> u8(5)', stored22, from_copy_22()) // #22
	c.check('char_b >>> i64(1)', size23, [size23]u8{}.len, [(int(char_b >>> i64(1)) & 1023) + 1]u8{}.len, stored23, [stored23]u8{}.len) // #23
	c.compare('char_b >>> i64(1)', size23, value_23()) // #23
	c.compare('stored char_b >>> i64(1)', stored23, from_copy_23()) // #23
	c.check('size_a >>> 3', size24, [size24]u8{}.len, [(int(size_a >>> 3) & 1023) + 1]u8{}.len, stored24, [stored24]u8{}.len) // #24
	c.compare('size_a >>> 3', size24, value_24()) // #24
	c.compare('stored size_a >>> 3', stored24, from_copy_24()) // #24
	c.check('size_a >>> u8(5)', size25, [size25]u8{}.len, [(int(size_a >>> u8(5)) & 1023) + 1]u8{}.len, stored25, [stored25]u8{}.len) // #25
	c.compare('size_a >>> u8(5)', size25, value_25()) // #25
	c.compare('stored size_a >>> u8(5)', stored25, from_copy_25()) // #25
	c.check('size_a >>> i64(1)', size26, [size26]u8{}.len, [(int(size_a >>> i64(1)) & 1023) + 1]u8{}.len, stored26, [stored26]u8{}.len) // #26
	c.compare('size_a >>> i64(1)', size26, value_26()) // #26
	c.compare('stored size_a >>> i64(1)', stored26, from_copy_26()) // #26
	c.check('size_b >>> 3', size27, [size27]u8{}.len, [(int(size_b >>> 3) & 1023) + 1]u8{}.len, stored27, [stored27]u8{}.len) // #27
	c.compare('size_b >>> 3', size27, value_27()) // #27
	c.compare('stored size_b >>> 3', stored27, from_copy_27()) // #27
	c.check('size_b >>> u8(5)', size28, [size28]u8{}.len, [(int(size_b >>> u8(5)) & 1023) + 1]u8{}.len, stored28, [stored28]u8{}.len) // #28
	c.compare('size_b >>> u8(5)', size28, value_28()) // #28
	c.compare('stored size_b >>> u8(5)', stored28, from_copy_28()) // #28
	c.check('size_b >>> i64(1)', size29, [size29]u8{}.len, [(int(size_b >>> i64(1)) & 1023) + 1]u8{}.len, stored29, [stored29]u8{}.len) // #29
	c.compare('size_b >>> i64(1)', size29, value_29()) // #29
	c.compare('stored size_b >>> i64(1)', stored29, from_copy_29()) // #29
}

fn main() {
	mut c := Counter{}
	part0(mut c)
	println('different lengths: ${c.lengths}')
	eprintln('different functions: ${c.functions}')
}
