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

const copy0 = i8(i8_b | u16_b) // #0
const size0 = (int(i8(i8_b | u16_b)) & 1023) + 1 // #0
const stored0 = (int(copy0) & 1023) + 1 // #0
fn value_0() int { return (int(i8(i8_b | u16_b)) & 1023) + 1 } // #0
fn from_copy_0() int { return (int(copy0) & 1023) + 1 } // #0
const copy1 = i8(u8_a - u16_a) // #1
const size1 = (int(i8(u8_a - u16_a)) & 1023) + 1 // #1
const stored1 = (int(copy1) & 1023) + 1 // #1
fn value_1() int { return (int(i8(u8_a - u16_a)) & 1023) + 1 } // #1
fn from_copy_1() int { return (int(copy1) & 1023) + 1 } // #1
const copy2 = i8(sum_b - u32_b) // #2
const size2 = (int(i8(sum_b - u32_b)) & 1023) + 1 // #2
const stored2 = (int(copy2) & 1023) + 1 // #2
fn value_2() int { return (int(i8(sum_b - u32_b)) & 1023) + 1 } // #2
fn from_copy_2() int { return (int(copy2) & 1023) + 1 } // #2
const copy3 = i8(lit_a * u8_a) // #3
const size3 = (int(i8(lit_a * u8_a)) & 1023) + 1 // #3
const stored3 = (int(copy3) & 1023) + 1 // #3
fn value_3() int { return (int(i8(lit_a * u8_a)) & 1023) + 1 } // #3
fn from_copy_3() int { return (int(copy3) & 1023) + 1 } // #3
const copy4 = i8(i32_a + u32_b) // #4
const size4 = (int(i8(i32_a + u32_b)) & 1023) + 1 // #4
const stored4 = (int(copy4) & 1023) + 1 // #4
fn value_4() int { return (int(i8(i32_a + u32_b)) & 1023) + 1 } // #4
fn from_copy_4() int { return (int(copy4) & 1023) + 1 } // #4
const copy5 = i8(~u8_a) // #5
const size5 = (int(i8(~u8_a)) & 1023) + 1 // #5
const stored5 = (int(copy5) & 1023) + 1 // #5
fn value_5() int { return (int(i8(~u8_a)) & 1023) + 1 } // #5
fn from_copy_5() int { return (int(copy5) & 1023) + 1 } // #5
const copy6 = i8(i8_a ^ u8_a) // #6
const size6 = (int(i8(i8_a ^ u8_a)) & 1023) + 1 // #6
const stored6 = (int(copy6) & 1023) + 1 // #6
fn value_6() int { return (int(i8(i8_a ^ u8_a)) & 1023) + 1 } // #6
fn from_copy_6() int { return (int(copy6) & 1023) + 1 } // #6
const copy7 = i8(i16_a & u32_a) // #7
const size7 = (int(i8(i16_a & u32_a)) & 1023) + 1 // #7
const stored7 = (int(copy7) & 1023) + 1 // #7
fn value_7() int { return (int(i8(i16_a & u32_a)) & 1023) + 1 } // #7
fn from_copy_7() int { return (int(copy7) & 1023) + 1 } // #7
const copy8 = u8(i8_b | u16_b) // #8
const size8 = (int(u8(i8_b | u16_b)) & 1023) + 1 // #8
const stored8 = (int(copy8) & 1023) + 1 // #8
fn value_8() int { return (int(u8(i8_b | u16_b)) & 1023) + 1 } // #8
fn from_copy_8() int { return (int(copy8) & 1023) + 1 } // #8
const copy9 = u8(u8_a - u16_a) // #9
const size9 = (int(u8(u8_a - u16_a)) & 1023) + 1 // #9
const stored9 = (int(copy9) & 1023) + 1 // #9
fn value_9() int { return (int(u8(u8_a - u16_a)) & 1023) + 1 } // #9
fn from_copy_9() int { return (int(copy9) & 1023) + 1 } // #9
const copy10 = u8(sum_b - u32_b) // #10
const size10 = (int(u8(sum_b - u32_b)) & 1023) + 1 // #10
const stored10 = (int(copy10) & 1023) + 1 // #10
fn value_10() int { return (int(u8(sum_b - u32_b)) & 1023) + 1 } // #10
fn from_copy_10() int { return (int(copy10) & 1023) + 1 } // #10
const copy11 = u8(lit_a * u8_a) // #11
const size11 = (int(u8(lit_a * u8_a)) & 1023) + 1 // #11
const stored11 = (int(copy11) & 1023) + 1 // #11
fn value_11() int { return (int(u8(lit_a * u8_a)) & 1023) + 1 } // #11
fn from_copy_11() int { return (int(copy11) & 1023) + 1 } // #11
const copy12 = u8(i32_a + u32_b) // #12
const size12 = (int(u8(i32_a + u32_b)) & 1023) + 1 // #12
const stored12 = (int(copy12) & 1023) + 1 // #12
fn value_12() int { return (int(u8(i32_a + u32_b)) & 1023) + 1 } // #12
fn from_copy_12() int { return (int(copy12) & 1023) + 1 } // #12
const copy13 = u8(~u8_a) // #13
const size13 = (int(u8(~u8_a)) & 1023) + 1 // #13
const stored13 = (int(copy13) & 1023) + 1 // #13
fn value_13() int { return (int(u8(~u8_a)) & 1023) + 1 } // #13
fn from_copy_13() int { return (int(copy13) & 1023) + 1 } // #13
const copy14 = u8(i8_a ^ u8_a) // #14
const size14 = (int(u8(i8_a ^ u8_a)) & 1023) + 1 // #14
const stored14 = (int(copy14) & 1023) + 1 // #14
fn value_14() int { return (int(u8(i8_a ^ u8_a)) & 1023) + 1 } // #14
fn from_copy_14() int { return (int(copy14) & 1023) + 1 } // #14
const copy15 = u8(i16_a & u32_a) // #15
const size15 = (int(u8(i16_a & u32_a)) & 1023) + 1 // #15
const stored15 = (int(copy15) & 1023) + 1 // #15
fn value_15() int { return (int(u8(i16_a & u32_a)) & 1023) + 1 } // #15
fn from_copy_15() int { return (int(copy15) & 1023) + 1 } // #15
const copy16 = i16(i8_b | u16_b) // #16
const size16 = (int(i16(i8_b | u16_b)) & 1023) + 1 // #16
const stored16 = (int(copy16) & 1023) + 1 // #16
fn value_16() int { return (int(i16(i8_b | u16_b)) & 1023) + 1 } // #16
fn from_copy_16() int { return (int(copy16) & 1023) + 1 } // #16
const copy17 = i16(u8_a - u16_a) // #17
const size17 = (int(i16(u8_a - u16_a)) & 1023) + 1 // #17
const stored17 = (int(copy17) & 1023) + 1 // #17
fn value_17() int { return (int(i16(u8_a - u16_a)) & 1023) + 1 } // #17
fn from_copy_17() int { return (int(copy17) & 1023) + 1 } // #17
const copy18 = i16(sum_b - u32_b) // #18
const size18 = (int(i16(sum_b - u32_b)) & 1023) + 1 // #18
const stored18 = (int(copy18) & 1023) + 1 // #18
fn value_18() int { return (int(i16(sum_b - u32_b)) & 1023) + 1 } // #18
fn from_copy_18() int { return (int(copy18) & 1023) + 1 } // #18
const copy19 = i16(lit_a * u8_a) // #19
const size19 = (int(i16(lit_a * u8_a)) & 1023) + 1 // #19
const stored19 = (int(copy19) & 1023) + 1 // #19
fn value_19() int { return (int(i16(lit_a * u8_a)) & 1023) + 1 } // #19
fn from_copy_19() int { return (int(copy19) & 1023) + 1 } // #19
const copy20 = i16(i32_a + u32_b) // #20
const size20 = (int(i16(i32_a + u32_b)) & 1023) + 1 // #20
const stored20 = (int(copy20) & 1023) + 1 // #20
fn value_20() int { return (int(i16(i32_a + u32_b)) & 1023) + 1 } // #20
fn from_copy_20() int { return (int(copy20) & 1023) + 1 } // #20
const copy21 = i16(~u8_a) // #21
const size21 = (int(i16(~u8_a)) & 1023) + 1 // #21
const stored21 = (int(copy21) & 1023) + 1 // #21
fn value_21() int { return (int(i16(~u8_a)) & 1023) + 1 } // #21
fn from_copy_21() int { return (int(copy21) & 1023) + 1 } // #21
const copy22 = i16(i8_a ^ u8_a) // #22
const size22 = (int(i16(i8_a ^ u8_a)) & 1023) + 1 // #22
const stored22 = (int(copy22) & 1023) + 1 // #22
fn value_22() int { return (int(i16(i8_a ^ u8_a)) & 1023) + 1 } // #22
fn from_copy_22() int { return (int(copy22) & 1023) + 1 } // #22
const copy23 = i16(i16_a & u32_a) // #23
const size23 = (int(i16(i16_a & u32_a)) & 1023) + 1 // #23
const stored23 = (int(copy23) & 1023) + 1 // #23
fn value_23() int { return (int(i16(i16_a & u32_a)) & 1023) + 1 } // #23
fn from_copy_23() int { return (int(copy23) & 1023) + 1 } // #23
const copy24 = u16(i8_b | u16_b) // #24
const size24 = (int(u16(i8_b | u16_b)) & 1023) + 1 // #24
const stored24 = (int(copy24) & 1023) + 1 // #24
fn value_24() int { return (int(u16(i8_b | u16_b)) & 1023) + 1 } // #24
fn from_copy_24() int { return (int(copy24) & 1023) + 1 } // #24
const copy25 = u16(u8_a - u16_a) // #25
const size25 = (int(u16(u8_a - u16_a)) & 1023) + 1 // #25
const stored25 = (int(copy25) & 1023) + 1 // #25
fn value_25() int { return (int(u16(u8_a - u16_a)) & 1023) + 1 } // #25
fn from_copy_25() int { return (int(copy25) & 1023) + 1 } // #25
const copy26 = u16(sum_b - u32_b) // #26
const size26 = (int(u16(sum_b - u32_b)) & 1023) + 1 // #26
const stored26 = (int(copy26) & 1023) + 1 // #26
fn value_26() int { return (int(u16(sum_b - u32_b)) & 1023) + 1 } // #26
fn from_copy_26() int { return (int(copy26) & 1023) + 1 } // #26
const copy27 = u16(lit_a * u8_a) // #27
const size27 = (int(u16(lit_a * u8_a)) & 1023) + 1 // #27
const stored27 = (int(copy27) & 1023) + 1 // #27
fn value_27() int { return (int(u16(lit_a * u8_a)) & 1023) + 1 } // #27
fn from_copy_27() int { return (int(copy27) & 1023) + 1 } // #27
const copy28 = u16(i32_a + u32_b) // #28
const size28 = (int(u16(i32_a + u32_b)) & 1023) + 1 // #28
const stored28 = (int(copy28) & 1023) + 1 // #28
fn value_28() int { return (int(u16(i32_a + u32_b)) & 1023) + 1 } // #28
fn from_copy_28() int { return (int(copy28) & 1023) + 1 } // #28
const copy29 = u16(~u8_a) // #29
const size29 = (int(u16(~u8_a)) & 1023) + 1 // #29
const stored29 = (int(copy29) & 1023) + 1 // #29
fn value_29() int { return (int(u16(~u8_a)) & 1023) + 1 } // #29
fn from_copy_29() int { return (int(copy29) & 1023) + 1 } // #29
const copy30 = u16(i8_a ^ u8_a) // #30
const size30 = (int(u16(i8_a ^ u8_a)) & 1023) + 1 // #30
const stored30 = (int(copy30) & 1023) + 1 // #30
fn value_30() int { return (int(u16(i8_a ^ u8_a)) & 1023) + 1 } // #30
fn from_copy_30() int { return (int(copy30) & 1023) + 1 } // #30
const copy31 = u16(i16_a & u32_a) // #31
const size31 = (int(u16(i16_a & u32_a)) & 1023) + 1 // #31
const stored31 = (int(copy31) & 1023) + 1 // #31
fn value_31() int { return (int(u16(i16_a & u32_a)) & 1023) + 1 } // #31
fn from_copy_31() int { return (int(copy31) & 1023) + 1 } // #31
const copy32 = i32(i8_b | u16_b) // #32
const size32 = (int(i32(i8_b | u16_b)) & 1023) + 1 // #32
const stored32 = (int(copy32) & 1023) + 1 // #32
fn value_32() int { return (int(i32(i8_b | u16_b)) & 1023) + 1 } // #32
fn from_copy_32() int { return (int(copy32) & 1023) + 1 } // #32
const copy33 = i32(u8_a - u16_a) // #33
const size33 = (int(i32(u8_a - u16_a)) & 1023) + 1 // #33
const stored33 = (int(copy33) & 1023) + 1 // #33
fn value_33() int { return (int(i32(u8_a - u16_a)) & 1023) + 1 } // #33
fn from_copy_33() int { return (int(copy33) & 1023) + 1 } // #33
const copy34 = i32(sum_b - u32_b) // #34
const size34 = (int(i32(sum_b - u32_b)) & 1023) + 1 // #34
const stored34 = (int(copy34) & 1023) + 1 // #34
fn value_34() int { return (int(i32(sum_b - u32_b)) & 1023) + 1 } // #34
fn from_copy_34() int { return (int(copy34) & 1023) + 1 } // #34
const copy35 = i32(lit_a * u8_a) // #35
const size35 = (int(i32(lit_a * u8_a)) & 1023) + 1 // #35
const stored35 = (int(copy35) & 1023) + 1 // #35
fn value_35() int { return (int(i32(lit_a * u8_a)) & 1023) + 1 } // #35
fn from_copy_35() int { return (int(copy35) & 1023) + 1 } // #35
const copy36 = i32(i32_a + u32_b) // #36
const size36 = (int(i32(i32_a + u32_b)) & 1023) + 1 // #36
const stored36 = (int(copy36) & 1023) + 1 // #36
fn value_36() int { return (int(i32(i32_a + u32_b)) & 1023) + 1 } // #36
fn from_copy_36() int { return (int(copy36) & 1023) + 1 } // #36
const copy37 = i32(~u8_a) // #37
const size37 = (int(i32(~u8_a)) & 1023) + 1 // #37
const stored37 = (int(copy37) & 1023) + 1 // #37
fn value_37() int { return (int(i32(~u8_a)) & 1023) + 1 } // #37
fn from_copy_37() int { return (int(copy37) & 1023) + 1 } // #37
const copy38 = i32(i8_a ^ u8_a) // #38
const size38 = (int(i32(i8_a ^ u8_a)) & 1023) + 1 // #38
const stored38 = (int(copy38) & 1023) + 1 // #38
fn value_38() int { return (int(i32(i8_a ^ u8_a)) & 1023) + 1 } // #38
fn from_copy_38() int { return (int(copy38) & 1023) + 1 } // #38
const copy39 = i32(i16_a & u32_a) // #39
const size39 = (int(i32(i16_a & u32_a)) & 1023) + 1 // #39
const stored39 = (int(copy39) & 1023) + 1 // #39
fn value_39() int { return (int(i32(i16_a & u32_a)) & 1023) + 1 } // #39
fn from_copy_39() int { return (int(copy39) & 1023) + 1 } // #39
const copy40 = u32(i8_b | u16_b) // #40
const size40 = (int(u32(i8_b | u16_b)) & 1023) + 1 // #40
const stored40 = (int(copy40) & 1023) + 1 // #40
fn value_40() int { return (int(u32(i8_b | u16_b)) & 1023) + 1 } // #40
fn from_copy_40() int { return (int(copy40) & 1023) + 1 } // #40
const copy41 = u32(u8_a - u16_a) // #41
const size41 = (int(u32(u8_a - u16_a)) & 1023) + 1 // #41
const stored41 = (int(copy41) & 1023) + 1 // #41
fn value_41() int { return (int(u32(u8_a - u16_a)) & 1023) + 1 } // #41
fn from_copy_41() int { return (int(copy41) & 1023) + 1 } // #41
const copy42 = u32(sum_b - u32_b) // #42
const size42 = (int(u32(sum_b - u32_b)) & 1023) + 1 // #42
const stored42 = (int(copy42) & 1023) + 1 // #42
fn value_42() int { return (int(u32(sum_b - u32_b)) & 1023) + 1 } // #42
fn from_copy_42() int { return (int(copy42) & 1023) + 1 } // #42
const copy43 = u32(lit_a * u8_a) // #43
const size43 = (int(u32(lit_a * u8_a)) & 1023) + 1 // #43
const stored43 = (int(copy43) & 1023) + 1 // #43
fn value_43() int { return (int(u32(lit_a * u8_a)) & 1023) + 1 } // #43
fn from_copy_43() int { return (int(copy43) & 1023) + 1 } // #43
const copy44 = u32(i32_a + u32_b) // #44
const size44 = (int(u32(i32_a + u32_b)) & 1023) + 1 // #44
const stored44 = (int(copy44) & 1023) + 1 // #44
fn value_44() int { return (int(u32(i32_a + u32_b)) & 1023) + 1 } // #44
fn from_copy_44() int { return (int(copy44) & 1023) + 1 } // #44
const copy45 = u32(~u8_a) // #45
const size45 = (int(u32(~u8_a)) & 1023) + 1 // #45
const stored45 = (int(copy45) & 1023) + 1 // #45
fn value_45() int { return (int(u32(~u8_a)) & 1023) + 1 } // #45
fn from_copy_45() int { return (int(copy45) & 1023) + 1 } // #45
const copy46 = u32(i8_a ^ u8_a) // #46
const size46 = (int(u32(i8_a ^ u8_a)) & 1023) + 1 // #46
const stored46 = (int(copy46) & 1023) + 1 // #46
fn value_46() int { return (int(u32(i8_a ^ u8_a)) & 1023) + 1 } // #46
fn from_copy_46() int { return (int(copy46) & 1023) + 1 } // #46
const copy47 = u32(i16_a & u32_a) // #47
const size47 = (int(u32(i16_a & u32_a)) & 1023) + 1 // #47
const stored47 = (int(copy47) & 1023) + 1 // #47
fn value_47() int { return (int(u32(i16_a & u32_a)) & 1023) + 1 } // #47
fn from_copy_47() int { return (int(copy47) & 1023) + 1 } // #47
const copy48 = i64(i8_b | u16_b) // #48
const size48 = (int(i64(i8_b | u16_b)) & 1023) + 1 // #48
const stored48 = (int(copy48) & 1023) + 1 // #48
fn value_48() int { return (int(i64(i8_b | u16_b)) & 1023) + 1 } // #48
fn from_copy_48() int { return (int(copy48) & 1023) + 1 } // #48
const copy49 = i64(u8_a - u16_a) // #49
const size49 = (int(i64(u8_a - u16_a)) & 1023) + 1 // #49
const stored49 = (int(copy49) & 1023) + 1 // #49
fn value_49() int { return (int(i64(u8_a - u16_a)) & 1023) + 1 } // #49
fn from_copy_49() int { return (int(copy49) & 1023) + 1 } // #49
const copy50 = i64(sum_b - u32_b) // #50
const size50 = (int(i64(sum_b - u32_b)) & 1023) + 1 // #50
const stored50 = (int(copy50) & 1023) + 1 // #50
fn value_50() int { return (int(i64(sum_b - u32_b)) & 1023) + 1 } // #50
fn from_copy_50() int { return (int(copy50) & 1023) + 1 } // #50
const copy51 = i64(lit_a * u8_a) // #51
const size51 = (int(i64(lit_a * u8_a)) & 1023) + 1 // #51
const stored51 = (int(copy51) & 1023) + 1 // #51
fn value_51() int { return (int(i64(lit_a * u8_a)) & 1023) + 1 } // #51
fn from_copy_51() int { return (int(copy51) & 1023) + 1 } // #51
const copy52 = i64(i32_a + u32_b) // #52
const size52 = (int(i64(i32_a + u32_b)) & 1023) + 1 // #52
const stored52 = (int(copy52) & 1023) + 1 // #52
fn value_52() int { return (int(i64(i32_a + u32_b)) & 1023) + 1 } // #52
fn from_copy_52() int { return (int(copy52) & 1023) + 1 } // #52
const copy53 = i64(~u8_a) // #53
const size53 = (int(i64(~u8_a)) & 1023) + 1 // #53
const stored53 = (int(copy53) & 1023) + 1 // #53
fn value_53() int { return (int(i64(~u8_a)) & 1023) + 1 } // #53
fn from_copy_53() int { return (int(copy53) & 1023) + 1 } // #53
const copy54 = i64(i8_a ^ u8_a) // #54
const size54 = (int(i64(i8_a ^ u8_a)) & 1023) + 1 // #54
const stored54 = (int(copy54) & 1023) + 1 // #54
fn value_54() int { return (int(i64(i8_a ^ u8_a)) & 1023) + 1 } // #54
fn from_copy_54() int { return (int(copy54) & 1023) + 1 } // #54
const copy55 = i64(i16_a & u32_a) // #55
const size55 = (int(i64(i16_a & u32_a)) & 1023) + 1 // #55
const stored55 = (int(copy55) & 1023) + 1 // #55
fn value_55() int { return (int(i64(i16_a & u32_a)) & 1023) + 1 } // #55
fn from_copy_55() int { return (int(copy55) & 1023) + 1 } // #55
const copy56 = u64(i8_b | u16_b) // #56
const size56 = (int(u64(i8_b | u16_b)) & 1023) + 1 // #56
const stored56 = (int(copy56) & 1023) + 1 // #56
fn value_56() int { return (int(u64(i8_b | u16_b)) & 1023) + 1 } // #56
fn from_copy_56() int { return (int(copy56) & 1023) + 1 } // #56
const copy57 = u64(u8_a - u16_a) // #57
const size57 = (int(u64(u8_a - u16_a)) & 1023) + 1 // #57
const stored57 = (int(copy57) & 1023) + 1 // #57
fn value_57() int { return (int(u64(u8_a - u16_a)) & 1023) + 1 } // #57
fn from_copy_57() int { return (int(copy57) & 1023) + 1 } // #57
const copy58 = u64(sum_b - u32_b) // #58
const size58 = (int(u64(sum_b - u32_b)) & 1023) + 1 // #58
const stored58 = (int(copy58) & 1023) + 1 // #58
fn value_58() int { return (int(u64(sum_b - u32_b)) & 1023) + 1 } // #58
fn from_copy_58() int { return (int(copy58) & 1023) + 1 } // #58
const copy59 = u64(lit_a * u8_a) // #59
const size59 = (int(u64(lit_a * u8_a)) & 1023) + 1 // #59
const stored59 = (int(copy59) & 1023) + 1 // #59
fn value_59() int { return (int(u64(lit_a * u8_a)) & 1023) + 1 } // #59
fn from_copy_59() int { return (int(copy59) & 1023) + 1 } // #59
const copy60 = u64(i32_a + u32_b) // #60
const size60 = (int(u64(i32_a + u32_b)) & 1023) + 1 // #60
const stored60 = (int(copy60) & 1023) + 1 // #60
fn value_60() int { return (int(u64(i32_a + u32_b)) & 1023) + 1 } // #60
fn from_copy_60() int { return (int(copy60) & 1023) + 1 } // #60
const copy61 = u64(~u8_a) // #61
const size61 = (int(u64(~u8_a)) & 1023) + 1 // #61
const stored61 = (int(copy61) & 1023) + 1 // #61
fn value_61() int { return (int(u64(~u8_a)) & 1023) + 1 } // #61
fn from_copy_61() int { return (int(copy61) & 1023) + 1 } // #61
const copy62 = u64(i8_a ^ u8_a) // #62
const size62 = (int(u64(i8_a ^ u8_a)) & 1023) + 1 // #62
const stored62 = (int(copy62) & 1023) + 1 // #62
fn value_62() int { return (int(u64(i8_a ^ u8_a)) & 1023) + 1 } // #62
fn from_copy_62() int { return (int(copy62) & 1023) + 1 } // #62
const copy63 = u64(i16_a & u32_a) // #63
const size63 = (int(u64(i16_a & u32_a)) & 1023) + 1 // #63
const stored63 = (int(copy63) & 1023) + 1 // #63
fn value_63() int { return (int(u64(i16_a & u32_a)) & 1023) + 1 } // #63
fn from_copy_63() int { return (int(copy63) & 1023) + 1 } // #63
const copy64 = int(i8_b | u16_b) // #64
const size64 = (int(int(i8_b | u16_b)) & 1023) + 1 // #64
const stored64 = (int(copy64) & 1023) + 1 // #64
fn value_64() int { return (int(int(i8_b | u16_b)) & 1023) + 1 } // #64
fn from_copy_64() int { return (int(copy64) & 1023) + 1 } // #64
const copy65 = int(u8_a - u16_a) // #65
const size65 = (int(int(u8_a - u16_a)) & 1023) + 1 // #65
const stored65 = (int(copy65) & 1023) + 1 // #65
fn value_65() int { return (int(int(u8_a - u16_a)) & 1023) + 1 } // #65
fn from_copy_65() int { return (int(copy65) & 1023) + 1 } // #65
const copy66 = int(sum_b - u32_b) // #66
const size66 = (int(int(sum_b - u32_b)) & 1023) + 1 // #66
const stored66 = (int(copy66) & 1023) + 1 // #66
fn value_66() int { return (int(int(sum_b - u32_b)) & 1023) + 1 } // #66
fn from_copy_66() int { return (int(copy66) & 1023) + 1 } // #66
const copy67 = int(lit_a * u8_a) // #67
const size67 = (int(int(lit_a * u8_a)) & 1023) + 1 // #67
const stored67 = (int(copy67) & 1023) + 1 // #67
fn value_67() int { return (int(int(lit_a * u8_a)) & 1023) + 1 } // #67
fn from_copy_67() int { return (int(copy67) & 1023) + 1 } // #67
const copy68 = int(i32_a + u32_b) // #68
const size68 = (int(int(i32_a + u32_b)) & 1023) + 1 // #68
const stored68 = (int(copy68) & 1023) + 1 // #68
fn value_68() int { return (int(int(i32_a + u32_b)) & 1023) + 1 } // #68
fn from_copy_68() int { return (int(copy68) & 1023) + 1 } // #68
const copy69 = int(~u8_a) // #69
const size69 = (int(int(~u8_a)) & 1023) + 1 // #69
const stored69 = (int(copy69) & 1023) + 1 // #69
fn value_69() int { return (int(int(~u8_a)) & 1023) + 1 } // #69
fn from_copy_69() int { return (int(copy69) & 1023) + 1 } // #69
const copy70 = int(i8_a ^ u8_a) // #70
const size70 = (int(int(i8_a ^ u8_a)) & 1023) + 1 // #70
const stored70 = (int(copy70) & 1023) + 1 // #70
fn value_70() int { return (int(int(i8_a ^ u8_a)) & 1023) + 1 } // #70
fn from_copy_70() int { return (int(copy70) & 1023) + 1 } // #70
const copy71 = int(i16_a & u32_a) // #71
const size71 = (int(int(i16_a & u32_a)) & 1023) + 1 // #71
const stored71 = (int(copy71) & 1023) + 1 // #71
fn value_71() int { return (int(int(i16_a & u32_a)) & 1023) + 1 } // #71
fn from_copy_71() int { return (int(copy71) & 1023) + 1 } // #71

fn part0(mut c Counter) {
	c.check('i8(i8_b | u16_b)', size0, [size0]u8{}.len, [(int(i8(i8_b | u16_b)) & 1023) + 1]u8{}.len, stored0, [stored0]u8{}.len) // #0
	c.compare('i8(i8_b | u16_b)', size0, value_0()) // #0
	c.compare('stored i8(i8_b | u16_b)', stored0, from_copy_0()) // #0
	c.check('i8(u8_a - u16_a)', size1, [size1]u8{}.len, [(int(i8(u8_a - u16_a)) & 1023) + 1]u8{}.len, stored1, [stored1]u8{}.len) // #1
	c.compare('i8(u8_a - u16_a)', size1, value_1()) // #1
	c.compare('stored i8(u8_a - u16_a)', stored1, from_copy_1()) // #1
	c.check('i8(sum_b - u32_b)', size2, [size2]u8{}.len, [(int(i8(sum_b - u32_b)) & 1023) + 1]u8{}.len, stored2, [stored2]u8{}.len) // #2
	c.compare('i8(sum_b - u32_b)', size2, value_2()) // #2
	c.compare('stored i8(sum_b - u32_b)', stored2, from_copy_2()) // #2
	c.check('i8(lit_a * u8_a)', size3, [size3]u8{}.len, [(int(i8(lit_a * u8_a)) & 1023) + 1]u8{}.len, stored3, [stored3]u8{}.len) // #3
	c.compare('i8(lit_a * u8_a)', size3, value_3()) // #3
	c.compare('stored i8(lit_a * u8_a)', stored3, from_copy_3()) // #3
	c.check('i8(i32_a + u32_b)', size4, [size4]u8{}.len, [(int(i8(i32_a + u32_b)) & 1023) + 1]u8{}.len, stored4, [stored4]u8{}.len) // #4
	c.compare('i8(i32_a + u32_b)', size4, value_4()) // #4
	c.compare('stored i8(i32_a + u32_b)', stored4, from_copy_4()) // #4
	c.check('i8(~u8_a)', size5, [size5]u8{}.len, [(int(i8(~u8_a)) & 1023) + 1]u8{}.len, stored5, [stored5]u8{}.len) // #5
	c.compare('i8(~u8_a)', size5, value_5()) // #5
	c.compare('stored i8(~u8_a)', stored5, from_copy_5()) // #5
	c.check('i8(i8_a ^ u8_a)', size6, [size6]u8{}.len, [(int(i8(i8_a ^ u8_a)) & 1023) + 1]u8{}.len, stored6, [stored6]u8{}.len) // #6
	c.compare('i8(i8_a ^ u8_a)', size6, value_6()) // #6
	c.compare('stored i8(i8_a ^ u8_a)', stored6, from_copy_6()) // #6
	c.check('i8(i16_a & u32_a)', size7, [size7]u8{}.len, [(int(i8(i16_a & u32_a)) & 1023) + 1]u8{}.len, stored7, [stored7]u8{}.len) // #7
	c.compare('i8(i16_a & u32_a)', size7, value_7()) // #7
	c.compare('stored i8(i16_a & u32_a)', stored7, from_copy_7()) // #7
	c.check('u8(i8_b | u16_b)', size8, [size8]u8{}.len, [(int(u8(i8_b | u16_b)) & 1023) + 1]u8{}.len, stored8, [stored8]u8{}.len) // #8
	c.compare('u8(i8_b | u16_b)', size8, value_8()) // #8
	c.compare('stored u8(i8_b | u16_b)', stored8, from_copy_8()) // #8
	c.check('u8(u8_a - u16_a)', size9, [size9]u8{}.len, [(int(u8(u8_a - u16_a)) & 1023) + 1]u8{}.len, stored9, [stored9]u8{}.len) // #9
	c.compare('u8(u8_a - u16_a)', size9, value_9()) // #9
	c.compare('stored u8(u8_a - u16_a)', stored9, from_copy_9()) // #9
	c.check('u8(sum_b - u32_b)', size10, [size10]u8{}.len, [(int(u8(sum_b - u32_b)) & 1023) + 1]u8{}.len, stored10, [stored10]u8{}.len) // #10
	c.compare('u8(sum_b - u32_b)', size10, value_10()) // #10
	c.compare('stored u8(sum_b - u32_b)', stored10, from_copy_10()) // #10
	c.check('u8(lit_a * u8_a)', size11, [size11]u8{}.len, [(int(u8(lit_a * u8_a)) & 1023) + 1]u8{}.len, stored11, [stored11]u8{}.len) // #11
	c.compare('u8(lit_a * u8_a)', size11, value_11()) // #11
	c.compare('stored u8(lit_a * u8_a)', stored11, from_copy_11()) // #11
	c.check('u8(i32_a + u32_b)', size12, [size12]u8{}.len, [(int(u8(i32_a + u32_b)) & 1023) + 1]u8{}.len, stored12, [stored12]u8{}.len) // #12
	c.compare('u8(i32_a + u32_b)', size12, value_12()) // #12
	c.compare('stored u8(i32_a + u32_b)', stored12, from_copy_12()) // #12
	c.check('u8(~u8_a)', size13, [size13]u8{}.len, [(int(u8(~u8_a)) & 1023) + 1]u8{}.len, stored13, [stored13]u8{}.len) // #13
	c.compare('u8(~u8_a)', size13, value_13()) // #13
	c.compare('stored u8(~u8_a)', stored13, from_copy_13()) // #13
	c.check('u8(i8_a ^ u8_a)', size14, [size14]u8{}.len, [(int(u8(i8_a ^ u8_a)) & 1023) + 1]u8{}.len, stored14, [stored14]u8{}.len) // #14
	c.compare('u8(i8_a ^ u8_a)', size14, value_14()) // #14
	c.compare('stored u8(i8_a ^ u8_a)', stored14, from_copy_14()) // #14
	c.check('u8(i16_a & u32_a)', size15, [size15]u8{}.len, [(int(u8(i16_a & u32_a)) & 1023) + 1]u8{}.len, stored15, [stored15]u8{}.len) // #15
	c.compare('u8(i16_a & u32_a)', size15, value_15()) // #15
	c.compare('stored u8(i16_a & u32_a)', stored15, from_copy_15()) // #15
	c.check('i16(i8_b | u16_b)', size16, [size16]u8{}.len, [(int(i16(i8_b | u16_b)) & 1023) + 1]u8{}.len, stored16, [stored16]u8{}.len) // #16
	c.compare('i16(i8_b | u16_b)', size16, value_16()) // #16
	c.compare('stored i16(i8_b | u16_b)', stored16, from_copy_16()) // #16
	c.check('i16(u8_a - u16_a)', size17, [size17]u8{}.len, [(int(i16(u8_a - u16_a)) & 1023) + 1]u8{}.len, stored17, [stored17]u8{}.len) // #17
	c.compare('i16(u8_a - u16_a)', size17, value_17()) // #17
	c.compare('stored i16(u8_a - u16_a)', stored17, from_copy_17()) // #17
	c.check('i16(sum_b - u32_b)', size18, [size18]u8{}.len, [(int(i16(sum_b - u32_b)) & 1023) + 1]u8{}.len, stored18, [stored18]u8{}.len) // #18
	c.compare('i16(sum_b - u32_b)', size18, value_18()) // #18
	c.compare('stored i16(sum_b - u32_b)', stored18, from_copy_18()) // #18
	c.check('i16(lit_a * u8_a)', size19, [size19]u8{}.len, [(int(i16(lit_a * u8_a)) & 1023) + 1]u8{}.len, stored19, [stored19]u8{}.len) // #19
	c.compare('i16(lit_a * u8_a)', size19, value_19()) // #19
	c.compare('stored i16(lit_a * u8_a)', stored19, from_copy_19()) // #19
	c.check('i16(i32_a + u32_b)', size20, [size20]u8{}.len, [(int(i16(i32_a + u32_b)) & 1023) + 1]u8{}.len, stored20, [stored20]u8{}.len) // #20
	c.compare('i16(i32_a + u32_b)', size20, value_20()) // #20
	c.compare('stored i16(i32_a + u32_b)', stored20, from_copy_20()) // #20
	c.check('i16(~u8_a)', size21, [size21]u8{}.len, [(int(i16(~u8_a)) & 1023) + 1]u8{}.len, stored21, [stored21]u8{}.len) // #21
	c.compare('i16(~u8_a)', size21, value_21()) // #21
	c.compare('stored i16(~u8_a)', stored21, from_copy_21()) // #21
	c.check('i16(i8_a ^ u8_a)', size22, [size22]u8{}.len, [(int(i16(i8_a ^ u8_a)) & 1023) + 1]u8{}.len, stored22, [stored22]u8{}.len) // #22
	c.compare('i16(i8_a ^ u8_a)', size22, value_22()) // #22
	c.compare('stored i16(i8_a ^ u8_a)', stored22, from_copy_22()) // #22
	c.check('i16(i16_a & u32_a)', size23, [size23]u8{}.len, [(int(i16(i16_a & u32_a)) & 1023) + 1]u8{}.len, stored23, [stored23]u8{}.len) // #23
	c.compare('i16(i16_a & u32_a)', size23, value_23()) // #23
	c.compare('stored i16(i16_a & u32_a)', stored23, from_copy_23()) // #23
	c.check('u16(i8_b | u16_b)', size24, [size24]u8{}.len, [(int(u16(i8_b | u16_b)) & 1023) + 1]u8{}.len, stored24, [stored24]u8{}.len) // #24
	c.compare('u16(i8_b | u16_b)', size24, value_24()) // #24
	c.compare('stored u16(i8_b | u16_b)', stored24, from_copy_24()) // #24
	c.check('u16(u8_a - u16_a)', size25, [size25]u8{}.len, [(int(u16(u8_a - u16_a)) & 1023) + 1]u8{}.len, stored25, [stored25]u8{}.len) // #25
	c.compare('u16(u8_a - u16_a)', size25, value_25()) // #25
	c.compare('stored u16(u8_a - u16_a)', stored25, from_copy_25()) // #25
	c.check('u16(sum_b - u32_b)', size26, [size26]u8{}.len, [(int(u16(sum_b - u32_b)) & 1023) + 1]u8{}.len, stored26, [stored26]u8{}.len) // #26
	c.compare('u16(sum_b - u32_b)', size26, value_26()) // #26
	c.compare('stored u16(sum_b - u32_b)', stored26, from_copy_26()) // #26
	c.check('u16(lit_a * u8_a)', size27, [size27]u8{}.len, [(int(u16(lit_a * u8_a)) & 1023) + 1]u8{}.len, stored27, [stored27]u8{}.len) // #27
	c.compare('u16(lit_a * u8_a)', size27, value_27()) // #27
	c.compare('stored u16(lit_a * u8_a)', stored27, from_copy_27()) // #27
	c.check('u16(i32_a + u32_b)', size28, [size28]u8{}.len, [(int(u16(i32_a + u32_b)) & 1023) + 1]u8{}.len, stored28, [stored28]u8{}.len) // #28
	c.compare('u16(i32_a + u32_b)', size28, value_28()) // #28
	c.compare('stored u16(i32_a + u32_b)', stored28, from_copy_28()) // #28
	c.check('u16(~u8_a)', size29, [size29]u8{}.len, [(int(u16(~u8_a)) & 1023) + 1]u8{}.len, stored29, [stored29]u8{}.len) // #29
	c.compare('u16(~u8_a)', size29, value_29()) // #29
	c.compare('stored u16(~u8_a)', stored29, from_copy_29()) // #29
}

fn part1(mut c Counter) {
	c.check('u16(i8_a ^ u8_a)', size30, [size30]u8{}.len, [(int(u16(i8_a ^ u8_a)) & 1023) + 1]u8{}.len, stored30, [stored30]u8{}.len) // #30
	c.compare('u16(i8_a ^ u8_a)', size30, value_30()) // #30
	c.compare('stored u16(i8_a ^ u8_a)', stored30, from_copy_30()) // #30
	c.check('u16(i16_a & u32_a)', size31, [size31]u8{}.len, [(int(u16(i16_a & u32_a)) & 1023) + 1]u8{}.len, stored31, [stored31]u8{}.len) // #31
	c.compare('u16(i16_a & u32_a)', size31, value_31()) // #31
	c.compare('stored u16(i16_a & u32_a)', stored31, from_copy_31()) // #31
	c.check('i32(i8_b | u16_b)', size32, [size32]u8{}.len, [(int(i32(i8_b | u16_b)) & 1023) + 1]u8{}.len, stored32, [stored32]u8{}.len) // #32
	c.compare('i32(i8_b | u16_b)', size32, value_32()) // #32
	c.compare('stored i32(i8_b | u16_b)', stored32, from_copy_32()) // #32
	c.check('i32(u8_a - u16_a)', size33, [size33]u8{}.len, [(int(i32(u8_a - u16_a)) & 1023) + 1]u8{}.len, stored33, [stored33]u8{}.len) // #33
	c.compare('i32(u8_a - u16_a)', size33, value_33()) // #33
	c.compare('stored i32(u8_a - u16_a)', stored33, from_copy_33()) // #33
	c.check('i32(sum_b - u32_b)', size34, [size34]u8{}.len, [(int(i32(sum_b - u32_b)) & 1023) + 1]u8{}.len, stored34, [stored34]u8{}.len) // #34
	c.compare('i32(sum_b - u32_b)', size34, value_34()) // #34
	c.compare('stored i32(sum_b - u32_b)', stored34, from_copy_34()) // #34
	c.check('i32(lit_a * u8_a)', size35, [size35]u8{}.len, [(int(i32(lit_a * u8_a)) & 1023) + 1]u8{}.len, stored35, [stored35]u8{}.len) // #35
	c.compare('i32(lit_a * u8_a)', size35, value_35()) // #35
	c.compare('stored i32(lit_a * u8_a)', stored35, from_copy_35()) // #35
	c.check('i32(i32_a + u32_b)', size36, [size36]u8{}.len, [(int(i32(i32_a + u32_b)) & 1023) + 1]u8{}.len, stored36, [stored36]u8{}.len) // #36
	c.compare('i32(i32_a + u32_b)', size36, value_36()) // #36
	c.compare('stored i32(i32_a + u32_b)', stored36, from_copy_36()) // #36
	c.check('i32(~u8_a)', size37, [size37]u8{}.len, [(int(i32(~u8_a)) & 1023) + 1]u8{}.len, stored37, [stored37]u8{}.len) // #37
	c.compare('i32(~u8_a)', size37, value_37()) // #37
	c.compare('stored i32(~u8_a)', stored37, from_copy_37()) // #37
	c.check('i32(i8_a ^ u8_a)', size38, [size38]u8{}.len, [(int(i32(i8_a ^ u8_a)) & 1023) + 1]u8{}.len, stored38, [stored38]u8{}.len) // #38
	c.compare('i32(i8_a ^ u8_a)', size38, value_38()) // #38
	c.compare('stored i32(i8_a ^ u8_a)', stored38, from_copy_38()) // #38
	c.check('i32(i16_a & u32_a)', size39, [size39]u8{}.len, [(int(i32(i16_a & u32_a)) & 1023) + 1]u8{}.len, stored39, [stored39]u8{}.len) // #39
	c.compare('i32(i16_a & u32_a)', size39, value_39()) // #39
	c.compare('stored i32(i16_a & u32_a)', stored39, from_copy_39()) // #39
	c.check('u32(i8_b | u16_b)', size40, [size40]u8{}.len, [(int(u32(i8_b | u16_b)) & 1023) + 1]u8{}.len, stored40, [stored40]u8{}.len) // #40
	c.compare('u32(i8_b | u16_b)', size40, value_40()) // #40
	c.compare('stored u32(i8_b | u16_b)', stored40, from_copy_40()) // #40
	c.check('u32(u8_a - u16_a)', size41, [size41]u8{}.len, [(int(u32(u8_a - u16_a)) & 1023) + 1]u8{}.len, stored41, [stored41]u8{}.len) // #41
	c.compare('u32(u8_a - u16_a)', size41, value_41()) // #41
	c.compare('stored u32(u8_a - u16_a)', stored41, from_copy_41()) // #41
	c.check('u32(sum_b - u32_b)', size42, [size42]u8{}.len, [(int(u32(sum_b - u32_b)) & 1023) + 1]u8{}.len, stored42, [stored42]u8{}.len) // #42
	c.compare('u32(sum_b - u32_b)', size42, value_42()) // #42
	c.compare('stored u32(sum_b - u32_b)', stored42, from_copy_42()) // #42
	c.check('u32(lit_a * u8_a)', size43, [size43]u8{}.len, [(int(u32(lit_a * u8_a)) & 1023) + 1]u8{}.len, stored43, [stored43]u8{}.len) // #43
	c.compare('u32(lit_a * u8_a)', size43, value_43()) // #43
	c.compare('stored u32(lit_a * u8_a)', stored43, from_copy_43()) // #43
	c.check('u32(i32_a + u32_b)', size44, [size44]u8{}.len, [(int(u32(i32_a + u32_b)) & 1023) + 1]u8{}.len, stored44, [stored44]u8{}.len) // #44
	c.compare('u32(i32_a + u32_b)', size44, value_44()) // #44
	c.compare('stored u32(i32_a + u32_b)', stored44, from_copy_44()) // #44
	c.check('u32(~u8_a)', size45, [size45]u8{}.len, [(int(u32(~u8_a)) & 1023) + 1]u8{}.len, stored45, [stored45]u8{}.len) // #45
	c.compare('u32(~u8_a)', size45, value_45()) // #45
	c.compare('stored u32(~u8_a)', stored45, from_copy_45()) // #45
	c.check('u32(i8_a ^ u8_a)', size46, [size46]u8{}.len, [(int(u32(i8_a ^ u8_a)) & 1023) + 1]u8{}.len, stored46, [stored46]u8{}.len) // #46
	c.compare('u32(i8_a ^ u8_a)', size46, value_46()) // #46
	c.compare('stored u32(i8_a ^ u8_a)', stored46, from_copy_46()) // #46
	c.check('u32(i16_a & u32_a)', size47, [size47]u8{}.len, [(int(u32(i16_a & u32_a)) & 1023) + 1]u8{}.len, stored47, [stored47]u8{}.len) // #47
	c.compare('u32(i16_a & u32_a)', size47, value_47()) // #47
	c.compare('stored u32(i16_a & u32_a)', stored47, from_copy_47()) // #47
	c.check('i64(i8_b | u16_b)', size48, [size48]u8{}.len, [(int(i64(i8_b | u16_b)) & 1023) + 1]u8{}.len, stored48, [stored48]u8{}.len) // #48
	c.compare('i64(i8_b | u16_b)', size48, value_48()) // #48
	c.compare('stored i64(i8_b | u16_b)', stored48, from_copy_48()) // #48
	c.check('i64(u8_a - u16_a)', size49, [size49]u8{}.len, [(int(i64(u8_a - u16_a)) & 1023) + 1]u8{}.len, stored49, [stored49]u8{}.len) // #49
	c.compare('i64(u8_a - u16_a)', size49, value_49()) // #49
	c.compare('stored i64(u8_a - u16_a)', stored49, from_copy_49()) // #49
	c.check('i64(sum_b - u32_b)', size50, [size50]u8{}.len, [(int(i64(sum_b - u32_b)) & 1023) + 1]u8{}.len, stored50, [stored50]u8{}.len) // #50
	c.compare('i64(sum_b - u32_b)', size50, value_50()) // #50
	c.compare('stored i64(sum_b - u32_b)', stored50, from_copy_50()) // #50
	c.check('i64(lit_a * u8_a)', size51, [size51]u8{}.len, [(int(i64(lit_a * u8_a)) & 1023) + 1]u8{}.len, stored51, [stored51]u8{}.len) // #51
	c.compare('i64(lit_a * u8_a)', size51, value_51()) // #51
	c.compare('stored i64(lit_a * u8_a)', stored51, from_copy_51()) // #51
	c.check('i64(i32_a + u32_b)', size52, [size52]u8{}.len, [(int(i64(i32_a + u32_b)) & 1023) + 1]u8{}.len, stored52, [stored52]u8{}.len) // #52
	c.compare('i64(i32_a + u32_b)', size52, value_52()) // #52
	c.compare('stored i64(i32_a + u32_b)', stored52, from_copy_52()) // #52
	c.check('i64(~u8_a)', size53, [size53]u8{}.len, [(int(i64(~u8_a)) & 1023) + 1]u8{}.len, stored53, [stored53]u8{}.len) // #53
	c.compare('i64(~u8_a)', size53, value_53()) // #53
	c.compare('stored i64(~u8_a)', stored53, from_copy_53()) // #53
	c.check('i64(i8_a ^ u8_a)', size54, [size54]u8{}.len, [(int(i64(i8_a ^ u8_a)) & 1023) + 1]u8{}.len, stored54, [stored54]u8{}.len) // #54
	c.compare('i64(i8_a ^ u8_a)', size54, value_54()) // #54
	c.compare('stored i64(i8_a ^ u8_a)', stored54, from_copy_54()) // #54
	c.check('i64(i16_a & u32_a)', size55, [size55]u8{}.len, [(int(i64(i16_a & u32_a)) & 1023) + 1]u8{}.len, stored55, [stored55]u8{}.len) // #55
	c.compare('i64(i16_a & u32_a)', size55, value_55()) // #55
	c.compare('stored i64(i16_a & u32_a)', stored55, from_copy_55()) // #55
	c.check('u64(i8_b | u16_b)', size56, [size56]u8{}.len, [(int(u64(i8_b | u16_b)) & 1023) + 1]u8{}.len, stored56, [stored56]u8{}.len) // #56
	c.compare('u64(i8_b | u16_b)', size56, value_56()) // #56
	c.compare('stored u64(i8_b | u16_b)', stored56, from_copy_56()) // #56
	c.check('u64(u8_a - u16_a)', size57, [size57]u8{}.len, [(int(u64(u8_a - u16_a)) & 1023) + 1]u8{}.len, stored57, [stored57]u8{}.len) // #57
	c.compare('u64(u8_a - u16_a)', size57, value_57()) // #57
	c.compare('stored u64(u8_a - u16_a)', stored57, from_copy_57()) // #57
	c.check('u64(sum_b - u32_b)', size58, [size58]u8{}.len, [(int(u64(sum_b - u32_b)) & 1023) + 1]u8{}.len, stored58, [stored58]u8{}.len) // #58
	c.compare('u64(sum_b - u32_b)', size58, value_58()) // #58
	c.compare('stored u64(sum_b - u32_b)', stored58, from_copy_58()) // #58
	c.check('u64(lit_a * u8_a)', size59, [size59]u8{}.len, [(int(u64(lit_a * u8_a)) & 1023) + 1]u8{}.len, stored59, [stored59]u8{}.len) // #59
	c.compare('u64(lit_a * u8_a)', size59, value_59()) // #59
	c.compare('stored u64(lit_a * u8_a)', stored59, from_copy_59()) // #59
}

fn part2(mut c Counter) {
	c.check('u64(i32_a + u32_b)', size60, [size60]u8{}.len, [(int(u64(i32_a + u32_b)) & 1023) + 1]u8{}.len, stored60, [stored60]u8{}.len) // #60
	c.compare('u64(i32_a + u32_b)', size60, value_60()) // #60
	c.compare('stored u64(i32_a + u32_b)', stored60, from_copy_60()) // #60
	c.check('u64(~u8_a)', size61, [size61]u8{}.len, [(int(u64(~u8_a)) & 1023) + 1]u8{}.len, stored61, [stored61]u8{}.len) // #61
	c.compare('u64(~u8_a)', size61, value_61()) // #61
	c.compare('stored u64(~u8_a)', stored61, from_copy_61()) // #61
	c.check('u64(i8_a ^ u8_a)', size62, [size62]u8{}.len, [(int(u64(i8_a ^ u8_a)) & 1023) + 1]u8{}.len, stored62, [stored62]u8{}.len) // #62
	c.compare('u64(i8_a ^ u8_a)', size62, value_62()) // #62
	c.compare('stored u64(i8_a ^ u8_a)', stored62, from_copy_62()) // #62
	c.check('u64(i16_a & u32_a)', size63, [size63]u8{}.len, [(int(u64(i16_a & u32_a)) & 1023) + 1]u8{}.len, stored63, [stored63]u8{}.len) // #63
	c.compare('u64(i16_a & u32_a)', size63, value_63()) // #63
	c.compare('stored u64(i16_a & u32_a)', stored63, from_copy_63()) // #63
	c.check('int(i8_b | u16_b)', size64, [size64]u8{}.len, [(int(int(i8_b | u16_b)) & 1023) + 1]u8{}.len, stored64, [stored64]u8{}.len) // #64
	c.compare('int(i8_b | u16_b)', size64, value_64()) // #64
	c.compare('stored int(i8_b | u16_b)', stored64, from_copy_64()) // #64
	c.check('int(u8_a - u16_a)', size65, [size65]u8{}.len, [(int(int(u8_a - u16_a)) & 1023) + 1]u8{}.len, stored65, [stored65]u8{}.len) // #65
	c.compare('int(u8_a - u16_a)', size65, value_65()) // #65
	c.compare('stored int(u8_a - u16_a)', stored65, from_copy_65()) // #65
	c.check('int(sum_b - u32_b)', size66, [size66]u8{}.len, [(int(int(sum_b - u32_b)) & 1023) + 1]u8{}.len, stored66, [stored66]u8{}.len) // #66
	c.compare('int(sum_b - u32_b)', size66, value_66()) // #66
	c.compare('stored int(sum_b - u32_b)', stored66, from_copy_66()) // #66
	c.check('int(lit_a * u8_a)', size67, [size67]u8{}.len, [(int(int(lit_a * u8_a)) & 1023) + 1]u8{}.len, stored67, [stored67]u8{}.len) // #67
	c.compare('int(lit_a * u8_a)', size67, value_67()) // #67
	c.compare('stored int(lit_a * u8_a)', stored67, from_copy_67()) // #67
	c.check('int(i32_a + u32_b)', size68, [size68]u8{}.len, [(int(int(i32_a + u32_b)) & 1023) + 1]u8{}.len, stored68, [stored68]u8{}.len) // #68
	c.compare('int(i32_a + u32_b)', size68, value_68()) // #68
	c.compare('stored int(i32_a + u32_b)', stored68, from_copy_68()) // #68
	c.check('int(~u8_a)', size69, [size69]u8{}.len, [(int(int(~u8_a)) & 1023) + 1]u8{}.len, stored69, [stored69]u8{}.len) // #69
	c.compare('int(~u8_a)', size69, value_69()) // #69
	c.compare('stored int(~u8_a)', stored69, from_copy_69()) // #69
	c.check('int(i8_a ^ u8_a)', size70, [size70]u8{}.len, [(int(int(i8_a ^ u8_a)) & 1023) + 1]u8{}.len, stored70, [stored70]u8{}.len) // #70
	c.compare('int(i8_a ^ u8_a)', size70, value_70()) // #70
	c.compare('stored int(i8_a ^ u8_a)', stored70, from_copy_70()) // #70
	c.check('int(i16_a & u32_a)', size71, [size71]u8{}.len, [(int(int(i16_a & u32_a)) & 1023) + 1]u8{}.len, stored71, [stored71]u8{}.len) // #71
	c.compare('int(i16_a & u32_a)', size71, value_71()) // #71
	c.compare('stored int(i16_a & u32_a)', stored71, from_copy_71()) // #71
}

fn main() {
	mut c := Counter{}
	part0(mut c)
	part1(mut c)
	part2(mut c)
	println('different lengths: ${c.lengths}')
	eprintln('different functions: ${c.functions}')
}
