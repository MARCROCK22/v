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

const copy0 = i8_a ^ rune_b // #0
const size0 = (int(i8_a ^ rune_b) & 1023) + 1 // #0
const stored0 = (int(copy0) & 1023) + 1 // #0
fn value_0() int { return (int(i8_a ^ rune_b) & 1023) + 1 } // #0
fn from_copy_0() int { return (int(copy0) & 1023) + 1 } // #0
const copy1 = i8_b ^ rune_a // #1
const size1 = (int(i8_b ^ rune_a) & 1023) + 1 // #1
const stored1 = (int(copy1) & 1023) + 1 // #1
fn value_1() int { return (int(i8_b ^ rune_a) & 1023) + 1 } // #1
fn from_copy_1() int { return (int(copy1) & 1023) + 1 } // #1
const copy2 = i8_a ^ usize_b // #2
const size2 = (int(i8_a ^ usize_b) & 1023) + 1 // #2
const stored2 = (int(copy2) & 1023) + 1 // #2
fn value_2() int { return (int(i8_a ^ usize_b) & 1023) + 1 } // #2
fn from_copy_2() int { return (int(copy2) & 1023) + 1 } // #2
const copy3 = i8_b ^ usize_a // #3
const size3 = (int(i8_b ^ usize_a) & 1023) + 1 // #3
const stored3 = (int(copy3) & 1023) + 1 // #3
fn value_3() int { return (int(i8_b ^ usize_a) & 1023) + 1 } // #3
fn from_copy_3() int { return (int(copy3) & 1023) + 1 } // #3
const copy4 = i8_a ^ isize_b // #4
const size4 = (int(i8_a ^ isize_b) & 1023) + 1 // #4
const stored4 = (int(copy4) & 1023) + 1 // #4
fn value_4() int { return (int(i8_a ^ isize_b) & 1023) + 1 } // #4
fn from_copy_4() int { return (int(copy4) & 1023) + 1 } // #4
const copy5 = i8_b ^ isize_a // #5
const size5 = (int(i8_b ^ isize_a) & 1023) + 1 // #5
const stored5 = (int(copy5) & 1023) + 1 // #5
fn value_5() int { return (int(i8_b ^ isize_a) & 1023) + 1 } // #5
fn from_copy_5() int { return (int(copy5) & 1023) + 1 } // #5
const copy6 = i8_a ^ char_b // #6
const size6 = (int(i8_a ^ char_b) & 1023) + 1 // #6
const stored6 = (int(copy6) & 1023) + 1 // #6
fn value_6() int { return (int(i8_a ^ char_b) & 1023) + 1 } // #6
fn from_copy_6() int { return (int(copy6) & 1023) + 1 } // #6
const copy7 = i8_b ^ char_a // #7
const size7 = (int(i8_b ^ char_a) & 1023) + 1 // #7
const stored7 = (int(copy7) & 1023) + 1 // #7
fn value_7() int { return (int(i8_b ^ char_a) & 1023) + 1 } // #7
fn from_copy_7() int { return (int(copy7) & 1023) + 1 } // #7
const copy8 = i8_a ^ size_b // #8
const size8 = (int(i8_a ^ size_b) & 1023) + 1 // #8
const stored8 = (int(copy8) & 1023) + 1 // #8
fn value_8() int { return (int(i8_a ^ size_b) & 1023) + 1 } // #8
fn from_copy_8() int { return (int(copy8) & 1023) + 1 } // #8
const copy9 = i8_b ^ size_a // #9
const size9 = (int(i8_b ^ size_a) & 1023) + 1 // #9
const stored9 = (int(copy9) & 1023) + 1 // #9
fn value_9() int { return (int(i8_b ^ size_a) & 1023) + 1 } // #9
fn from_copy_9() int { return (int(copy9) & 1023) + 1 } // #9
const copy10 = u8_a ^ rune_b // #10
const size10 = (int(u8_a ^ rune_b) & 1023) + 1 // #10
const stored10 = (int(copy10) & 1023) + 1 // #10
fn value_10() int { return (int(u8_a ^ rune_b) & 1023) + 1 } // #10
fn from_copy_10() int { return (int(copy10) & 1023) + 1 } // #10
const copy11 = u8_b ^ rune_a // #11
const size11 = (int(u8_b ^ rune_a) & 1023) + 1 // #11
const stored11 = (int(copy11) & 1023) + 1 // #11
fn value_11() int { return (int(u8_b ^ rune_a) & 1023) + 1 } // #11
fn from_copy_11() int { return (int(copy11) & 1023) + 1 } // #11
const copy12 = u8_a ^ usize_b // #12
const size12 = (int(u8_a ^ usize_b) & 1023) + 1 // #12
const stored12 = (int(copy12) & 1023) + 1 // #12
fn value_12() int { return (int(u8_a ^ usize_b) & 1023) + 1 } // #12
fn from_copy_12() int { return (int(copy12) & 1023) + 1 } // #12
const copy13 = u8_b ^ usize_a // #13
const size13 = (int(u8_b ^ usize_a) & 1023) + 1 // #13
const stored13 = (int(copy13) & 1023) + 1 // #13
fn value_13() int { return (int(u8_b ^ usize_a) & 1023) + 1 } // #13
fn from_copy_13() int { return (int(copy13) & 1023) + 1 } // #13
const copy14 = u8_a ^ isize_b // #14
const size14 = (int(u8_a ^ isize_b) & 1023) + 1 // #14
const stored14 = (int(copy14) & 1023) + 1 // #14
fn value_14() int { return (int(u8_a ^ isize_b) & 1023) + 1 } // #14
fn from_copy_14() int { return (int(copy14) & 1023) + 1 } // #14
const copy15 = u8_b ^ isize_a // #15
const size15 = (int(u8_b ^ isize_a) & 1023) + 1 // #15
const stored15 = (int(copy15) & 1023) + 1 // #15
fn value_15() int { return (int(u8_b ^ isize_a) & 1023) + 1 } // #15
fn from_copy_15() int { return (int(copy15) & 1023) + 1 } // #15
const copy16 = u8_a ^ char_b // #16
const size16 = (int(u8_a ^ char_b) & 1023) + 1 // #16
const stored16 = (int(copy16) & 1023) + 1 // #16
fn value_16() int { return (int(u8_a ^ char_b) & 1023) + 1 } // #16
fn from_copy_16() int { return (int(copy16) & 1023) + 1 } // #16
const copy17 = u8_b ^ char_a // #17
const size17 = (int(u8_b ^ char_a) & 1023) + 1 // #17
const stored17 = (int(copy17) & 1023) + 1 // #17
fn value_17() int { return (int(u8_b ^ char_a) & 1023) + 1 } // #17
fn from_copy_17() int { return (int(copy17) & 1023) + 1 } // #17
const copy18 = u8_a ^ size_b // #18
const size18 = (int(u8_a ^ size_b) & 1023) + 1 // #18
const stored18 = (int(copy18) & 1023) + 1 // #18
fn value_18() int { return (int(u8_a ^ size_b) & 1023) + 1 } // #18
fn from_copy_18() int { return (int(copy18) & 1023) + 1 } // #18
const copy19 = u8_b ^ size_a // #19
const size19 = (int(u8_b ^ size_a) & 1023) + 1 // #19
const stored19 = (int(copy19) & 1023) + 1 // #19
fn value_19() int { return (int(u8_b ^ size_a) & 1023) + 1 } // #19
fn from_copy_19() int { return (int(copy19) & 1023) + 1 } // #19
const copy20 = i16_a ^ rune_b // #20
const size20 = (int(i16_a ^ rune_b) & 1023) + 1 // #20
const stored20 = (int(copy20) & 1023) + 1 // #20
fn value_20() int { return (int(i16_a ^ rune_b) & 1023) + 1 } // #20
fn from_copy_20() int { return (int(copy20) & 1023) + 1 } // #20
const copy21 = i16_b ^ rune_a // #21
const size21 = (int(i16_b ^ rune_a) & 1023) + 1 // #21
const stored21 = (int(copy21) & 1023) + 1 // #21
fn value_21() int { return (int(i16_b ^ rune_a) & 1023) + 1 } // #21
fn from_copy_21() int { return (int(copy21) & 1023) + 1 } // #21
const copy22 = i16_a ^ usize_b // #22
const size22 = (int(i16_a ^ usize_b) & 1023) + 1 // #22
const stored22 = (int(copy22) & 1023) + 1 // #22
fn value_22() int { return (int(i16_a ^ usize_b) & 1023) + 1 } // #22
fn from_copy_22() int { return (int(copy22) & 1023) + 1 } // #22
const copy23 = i16_b ^ usize_a // #23
const size23 = (int(i16_b ^ usize_a) & 1023) + 1 // #23
const stored23 = (int(copy23) & 1023) + 1 // #23
fn value_23() int { return (int(i16_b ^ usize_a) & 1023) + 1 } // #23
fn from_copy_23() int { return (int(copy23) & 1023) + 1 } // #23
const copy24 = i16_a ^ isize_b // #24
const size24 = (int(i16_a ^ isize_b) & 1023) + 1 // #24
const stored24 = (int(copy24) & 1023) + 1 // #24
fn value_24() int { return (int(i16_a ^ isize_b) & 1023) + 1 } // #24
fn from_copy_24() int { return (int(copy24) & 1023) + 1 } // #24
const copy25 = i16_b ^ isize_a // #25
const size25 = (int(i16_b ^ isize_a) & 1023) + 1 // #25
const stored25 = (int(copy25) & 1023) + 1 // #25
fn value_25() int { return (int(i16_b ^ isize_a) & 1023) + 1 } // #25
fn from_copy_25() int { return (int(copy25) & 1023) + 1 } // #25
const copy26 = i16_a ^ char_b // #26
const size26 = (int(i16_a ^ char_b) & 1023) + 1 // #26
const stored26 = (int(copy26) & 1023) + 1 // #26
fn value_26() int { return (int(i16_a ^ char_b) & 1023) + 1 } // #26
fn from_copy_26() int { return (int(copy26) & 1023) + 1 } // #26
const copy27 = i16_b ^ char_a // #27
const size27 = (int(i16_b ^ char_a) & 1023) + 1 // #27
const stored27 = (int(copy27) & 1023) + 1 // #27
fn value_27() int { return (int(i16_b ^ char_a) & 1023) + 1 } // #27
fn from_copy_27() int { return (int(copy27) & 1023) + 1 } // #27
const copy28 = i16_a ^ size_b // #28
const size28 = (int(i16_a ^ size_b) & 1023) + 1 // #28
const stored28 = (int(copy28) & 1023) + 1 // #28
fn value_28() int { return (int(i16_a ^ size_b) & 1023) + 1 } // #28
fn from_copy_28() int { return (int(copy28) & 1023) + 1 } // #28
const copy29 = i16_b ^ size_a // #29
const size29 = (int(i16_b ^ size_a) & 1023) + 1 // #29
const stored29 = (int(copy29) & 1023) + 1 // #29
fn value_29() int { return (int(i16_b ^ size_a) & 1023) + 1 } // #29
fn from_copy_29() int { return (int(copy29) & 1023) + 1 } // #29
const copy30 = u16_a ^ rune_b // #30
const size30 = (int(u16_a ^ rune_b) & 1023) + 1 // #30
const stored30 = (int(copy30) & 1023) + 1 // #30
fn value_30() int { return (int(u16_a ^ rune_b) & 1023) + 1 } // #30
fn from_copy_30() int { return (int(copy30) & 1023) + 1 } // #30
const copy31 = u16_b ^ rune_a // #31
const size31 = (int(u16_b ^ rune_a) & 1023) + 1 // #31
const stored31 = (int(copy31) & 1023) + 1 // #31
fn value_31() int { return (int(u16_b ^ rune_a) & 1023) + 1 } // #31
fn from_copy_31() int { return (int(copy31) & 1023) + 1 } // #31
const copy32 = u16_a ^ usize_b // #32
const size32 = (int(u16_a ^ usize_b) & 1023) + 1 // #32
const stored32 = (int(copy32) & 1023) + 1 // #32
fn value_32() int { return (int(u16_a ^ usize_b) & 1023) + 1 } // #32
fn from_copy_32() int { return (int(copy32) & 1023) + 1 } // #32
const copy33 = u16_b ^ usize_a // #33
const size33 = (int(u16_b ^ usize_a) & 1023) + 1 // #33
const stored33 = (int(copy33) & 1023) + 1 // #33
fn value_33() int { return (int(u16_b ^ usize_a) & 1023) + 1 } // #33
fn from_copy_33() int { return (int(copy33) & 1023) + 1 } // #33
const copy34 = u16_a ^ isize_b // #34
const size34 = (int(u16_a ^ isize_b) & 1023) + 1 // #34
const stored34 = (int(copy34) & 1023) + 1 // #34
fn value_34() int { return (int(u16_a ^ isize_b) & 1023) + 1 } // #34
fn from_copy_34() int { return (int(copy34) & 1023) + 1 } // #34
const copy35 = u16_b ^ isize_a // #35
const size35 = (int(u16_b ^ isize_a) & 1023) + 1 // #35
const stored35 = (int(copy35) & 1023) + 1 // #35
fn value_35() int { return (int(u16_b ^ isize_a) & 1023) + 1 } // #35
fn from_copy_35() int { return (int(copy35) & 1023) + 1 } // #35
const copy36 = u16_a ^ char_b // #36
const size36 = (int(u16_a ^ char_b) & 1023) + 1 // #36
const stored36 = (int(copy36) & 1023) + 1 // #36
fn value_36() int { return (int(u16_a ^ char_b) & 1023) + 1 } // #36
fn from_copy_36() int { return (int(copy36) & 1023) + 1 } // #36
const copy37 = u16_b ^ char_a // #37
const size37 = (int(u16_b ^ char_a) & 1023) + 1 // #37
const stored37 = (int(copy37) & 1023) + 1 // #37
fn value_37() int { return (int(u16_b ^ char_a) & 1023) + 1 } // #37
fn from_copy_37() int { return (int(copy37) & 1023) + 1 } // #37
const copy38 = u16_a ^ size_b // #38
const size38 = (int(u16_a ^ size_b) & 1023) + 1 // #38
const stored38 = (int(copy38) & 1023) + 1 // #38
fn value_38() int { return (int(u16_a ^ size_b) & 1023) + 1 } // #38
fn from_copy_38() int { return (int(copy38) & 1023) + 1 } // #38
const copy39 = u16_b ^ size_a // #39
const size39 = (int(u16_b ^ size_a) & 1023) + 1 // #39
const stored39 = (int(copy39) & 1023) + 1 // #39
fn value_39() int { return (int(u16_b ^ size_a) & 1023) + 1 } // #39
fn from_copy_39() int { return (int(copy39) & 1023) + 1 } // #39
const copy40 = i32_a ^ rune_b // #40
const size40 = (int(i32_a ^ rune_b) & 1023) + 1 // #40
const stored40 = (int(copy40) & 1023) + 1 // #40
fn value_40() int { return (int(i32_a ^ rune_b) & 1023) + 1 } // #40
fn from_copy_40() int { return (int(copy40) & 1023) + 1 } // #40
const copy41 = i32_b ^ rune_a // #41
const size41 = (int(i32_b ^ rune_a) & 1023) + 1 // #41
const stored41 = (int(copy41) & 1023) + 1 // #41
fn value_41() int { return (int(i32_b ^ rune_a) & 1023) + 1 } // #41
fn from_copy_41() int { return (int(copy41) & 1023) + 1 } // #41
const copy42 = i32_a ^ usize_b // #42
const size42 = (int(i32_a ^ usize_b) & 1023) + 1 // #42
const stored42 = (int(copy42) & 1023) + 1 // #42
fn value_42() int { return (int(i32_a ^ usize_b) & 1023) + 1 } // #42
fn from_copy_42() int { return (int(copy42) & 1023) + 1 } // #42
const copy43 = i32_b ^ usize_a // #43
const size43 = (int(i32_b ^ usize_a) & 1023) + 1 // #43
const stored43 = (int(copy43) & 1023) + 1 // #43
fn value_43() int { return (int(i32_b ^ usize_a) & 1023) + 1 } // #43
fn from_copy_43() int { return (int(copy43) & 1023) + 1 } // #43
const copy44 = i32_a ^ isize_b // #44
const size44 = (int(i32_a ^ isize_b) & 1023) + 1 // #44
const stored44 = (int(copy44) & 1023) + 1 // #44
fn value_44() int { return (int(i32_a ^ isize_b) & 1023) + 1 } // #44
fn from_copy_44() int { return (int(copy44) & 1023) + 1 } // #44
const copy45 = i32_b ^ isize_a // #45
const size45 = (int(i32_b ^ isize_a) & 1023) + 1 // #45
const stored45 = (int(copy45) & 1023) + 1 // #45
fn value_45() int { return (int(i32_b ^ isize_a) & 1023) + 1 } // #45
fn from_copy_45() int { return (int(copy45) & 1023) + 1 } // #45
const copy46 = i32_a ^ char_b // #46
const size46 = (int(i32_a ^ char_b) & 1023) + 1 // #46
const stored46 = (int(copy46) & 1023) + 1 // #46
fn value_46() int { return (int(i32_a ^ char_b) & 1023) + 1 } // #46
fn from_copy_46() int { return (int(copy46) & 1023) + 1 } // #46
const copy47 = i32_b ^ char_a // #47
const size47 = (int(i32_b ^ char_a) & 1023) + 1 // #47
const stored47 = (int(copy47) & 1023) + 1 // #47
fn value_47() int { return (int(i32_b ^ char_a) & 1023) + 1 } // #47
fn from_copy_47() int { return (int(copy47) & 1023) + 1 } // #47
const copy48 = i32_a ^ size_b // #48
const size48 = (int(i32_a ^ size_b) & 1023) + 1 // #48
const stored48 = (int(copy48) & 1023) + 1 // #48
fn value_48() int { return (int(i32_a ^ size_b) & 1023) + 1 } // #48
fn from_copy_48() int { return (int(copy48) & 1023) + 1 } // #48
const copy49 = i32_b ^ size_a // #49
const size49 = (int(i32_b ^ size_a) & 1023) + 1 // #49
const stored49 = (int(copy49) & 1023) + 1 // #49
fn value_49() int { return (int(i32_b ^ size_a) & 1023) + 1 } // #49
fn from_copy_49() int { return (int(copy49) & 1023) + 1 } // #49
const copy50 = u32_a ^ rune_b // #50
const size50 = (int(u32_a ^ rune_b) & 1023) + 1 // #50
const stored50 = (int(copy50) & 1023) + 1 // #50
fn value_50() int { return (int(u32_a ^ rune_b) & 1023) + 1 } // #50
fn from_copy_50() int { return (int(copy50) & 1023) + 1 } // #50
const copy51 = u32_b ^ rune_a // #51
const size51 = (int(u32_b ^ rune_a) & 1023) + 1 // #51
const stored51 = (int(copy51) & 1023) + 1 // #51
fn value_51() int { return (int(u32_b ^ rune_a) & 1023) + 1 } // #51
fn from_copy_51() int { return (int(copy51) & 1023) + 1 } // #51
const copy52 = u32_a ^ usize_b // #52
const size52 = (int(u32_a ^ usize_b) & 1023) + 1 // #52
const stored52 = (int(copy52) & 1023) + 1 // #52
fn value_52() int { return (int(u32_a ^ usize_b) & 1023) + 1 } // #52
fn from_copy_52() int { return (int(copy52) & 1023) + 1 } // #52
const copy53 = u32_b ^ usize_a // #53
const size53 = (int(u32_b ^ usize_a) & 1023) + 1 // #53
const stored53 = (int(copy53) & 1023) + 1 // #53
fn value_53() int { return (int(u32_b ^ usize_a) & 1023) + 1 } // #53
fn from_copy_53() int { return (int(copy53) & 1023) + 1 } // #53
const copy54 = u32_a ^ isize_b // #54
const size54 = (int(u32_a ^ isize_b) & 1023) + 1 // #54
const stored54 = (int(copy54) & 1023) + 1 // #54
fn value_54() int { return (int(u32_a ^ isize_b) & 1023) + 1 } // #54
fn from_copy_54() int { return (int(copy54) & 1023) + 1 } // #54
const copy55 = u32_b ^ isize_a // #55
const size55 = (int(u32_b ^ isize_a) & 1023) + 1 // #55
const stored55 = (int(copy55) & 1023) + 1 // #55
fn value_55() int { return (int(u32_b ^ isize_a) & 1023) + 1 } // #55
fn from_copy_55() int { return (int(copy55) & 1023) + 1 } // #55
const copy56 = u32_a ^ char_b // #56
const size56 = (int(u32_a ^ char_b) & 1023) + 1 // #56
const stored56 = (int(copy56) & 1023) + 1 // #56
fn value_56() int { return (int(u32_a ^ char_b) & 1023) + 1 } // #56
fn from_copy_56() int { return (int(copy56) & 1023) + 1 } // #56
const copy57 = u32_b ^ char_a // #57
const size57 = (int(u32_b ^ char_a) & 1023) + 1 // #57
const stored57 = (int(copy57) & 1023) + 1 // #57
fn value_57() int { return (int(u32_b ^ char_a) & 1023) + 1 } // #57
fn from_copy_57() int { return (int(copy57) & 1023) + 1 } // #57
const copy58 = u32_a ^ size_b // #58
const size58 = (int(u32_a ^ size_b) & 1023) + 1 // #58
const stored58 = (int(copy58) & 1023) + 1 // #58
fn value_58() int { return (int(u32_a ^ size_b) & 1023) + 1 } // #58
fn from_copy_58() int { return (int(copy58) & 1023) + 1 } // #58
const copy59 = u32_b ^ size_a // #59
const size59 = (int(u32_b ^ size_a) & 1023) + 1 // #59
const stored59 = (int(copy59) & 1023) + 1 // #59
fn value_59() int { return (int(u32_b ^ size_a) & 1023) + 1 } // #59
fn from_copy_59() int { return (int(copy59) & 1023) + 1 } // #59
const copy60 = i64_a ^ rune_b // #60
const size60 = (int(i64_a ^ rune_b) & 1023) + 1 // #60
const stored60 = (int(copy60) & 1023) + 1 // #60
fn value_60() int { return (int(i64_a ^ rune_b) & 1023) + 1 } // #60
fn from_copy_60() int { return (int(copy60) & 1023) + 1 } // #60
const copy61 = i64_b ^ rune_a // #61
const size61 = (int(i64_b ^ rune_a) & 1023) + 1 // #61
const stored61 = (int(copy61) & 1023) + 1 // #61
fn value_61() int { return (int(i64_b ^ rune_a) & 1023) + 1 } // #61
fn from_copy_61() int { return (int(copy61) & 1023) + 1 } // #61
const copy62 = i64_a ^ usize_b // #62
const size62 = (int(i64_a ^ usize_b) & 1023) + 1 // #62
const stored62 = (int(copy62) & 1023) + 1 // #62
fn value_62() int { return (int(i64_a ^ usize_b) & 1023) + 1 } // #62
fn from_copy_62() int { return (int(copy62) & 1023) + 1 } // #62
const copy63 = i64_b ^ usize_a // #63
const size63 = (int(i64_b ^ usize_a) & 1023) + 1 // #63
const stored63 = (int(copy63) & 1023) + 1 // #63
fn value_63() int { return (int(i64_b ^ usize_a) & 1023) + 1 } // #63
fn from_copy_63() int { return (int(copy63) & 1023) + 1 } // #63
const copy64 = i64_a ^ isize_b // #64
const size64 = (int(i64_a ^ isize_b) & 1023) + 1 // #64
const stored64 = (int(copy64) & 1023) + 1 // #64
fn value_64() int { return (int(i64_a ^ isize_b) & 1023) + 1 } // #64
fn from_copy_64() int { return (int(copy64) & 1023) + 1 } // #64
const copy65 = i64_b ^ isize_a // #65
const size65 = (int(i64_b ^ isize_a) & 1023) + 1 // #65
const stored65 = (int(copy65) & 1023) + 1 // #65
fn value_65() int { return (int(i64_b ^ isize_a) & 1023) + 1 } // #65
fn from_copy_65() int { return (int(copy65) & 1023) + 1 } // #65
const copy66 = i64_a ^ char_b // #66
const size66 = (int(i64_a ^ char_b) & 1023) + 1 // #66
const stored66 = (int(copy66) & 1023) + 1 // #66
fn value_66() int { return (int(i64_a ^ char_b) & 1023) + 1 } // #66
fn from_copy_66() int { return (int(copy66) & 1023) + 1 } // #66
const copy67 = i64_b ^ char_a // #67
const size67 = (int(i64_b ^ char_a) & 1023) + 1 // #67
const stored67 = (int(copy67) & 1023) + 1 // #67
fn value_67() int { return (int(i64_b ^ char_a) & 1023) + 1 } // #67
fn from_copy_67() int { return (int(copy67) & 1023) + 1 } // #67
const copy68 = i64_a ^ size_b // #68
const size68 = (int(i64_a ^ size_b) & 1023) + 1 // #68
const stored68 = (int(copy68) & 1023) + 1 // #68
fn value_68() int { return (int(i64_a ^ size_b) & 1023) + 1 } // #68
fn from_copy_68() int { return (int(copy68) & 1023) + 1 } // #68
const copy69 = i64_b ^ size_a // #69
const size69 = (int(i64_b ^ size_a) & 1023) + 1 // #69
const stored69 = (int(copy69) & 1023) + 1 // #69
fn value_69() int { return (int(i64_b ^ size_a) & 1023) + 1 } // #69
fn from_copy_69() int { return (int(copy69) & 1023) + 1 } // #69
const copy70 = u64_a ^ rune_b // #70
const size70 = (int(u64_a ^ rune_b) & 1023) + 1 // #70
const stored70 = (int(copy70) & 1023) + 1 // #70
fn value_70() int { return (int(u64_a ^ rune_b) & 1023) + 1 } // #70
fn from_copy_70() int { return (int(copy70) & 1023) + 1 } // #70
const copy71 = u64_b ^ rune_a // #71
const size71 = (int(u64_b ^ rune_a) & 1023) + 1 // #71
const stored71 = (int(copy71) & 1023) + 1 // #71
fn value_71() int { return (int(u64_b ^ rune_a) & 1023) + 1 } // #71
fn from_copy_71() int { return (int(copy71) & 1023) + 1 } // #71
const copy72 = u64_a ^ usize_b // #72
const size72 = (int(u64_a ^ usize_b) & 1023) + 1 // #72
const stored72 = (int(copy72) & 1023) + 1 // #72
fn value_72() int { return (int(u64_a ^ usize_b) & 1023) + 1 } // #72
fn from_copy_72() int { return (int(copy72) & 1023) + 1 } // #72
const copy73 = u64_b ^ usize_a // #73
const size73 = (int(u64_b ^ usize_a) & 1023) + 1 // #73
const stored73 = (int(copy73) & 1023) + 1 // #73
fn value_73() int { return (int(u64_b ^ usize_a) & 1023) + 1 } // #73
fn from_copy_73() int { return (int(copy73) & 1023) + 1 } // #73
const copy74 = u64_a ^ isize_b // #74
const size74 = (int(u64_a ^ isize_b) & 1023) + 1 // #74
const stored74 = (int(copy74) & 1023) + 1 // #74
fn value_74() int { return (int(u64_a ^ isize_b) & 1023) + 1 } // #74
fn from_copy_74() int { return (int(copy74) & 1023) + 1 } // #74
const copy75 = u64_b ^ isize_a // #75
const size75 = (int(u64_b ^ isize_a) & 1023) + 1 // #75
const stored75 = (int(copy75) & 1023) + 1 // #75
fn value_75() int { return (int(u64_b ^ isize_a) & 1023) + 1 } // #75
fn from_copy_75() int { return (int(copy75) & 1023) + 1 } // #75
const copy76 = u64_a ^ char_b // #76
const size76 = (int(u64_a ^ char_b) & 1023) + 1 // #76
const stored76 = (int(copy76) & 1023) + 1 // #76
fn value_76() int { return (int(u64_a ^ char_b) & 1023) + 1 } // #76
fn from_copy_76() int { return (int(copy76) & 1023) + 1 } // #76
const copy77 = u64_b ^ char_a // #77
const size77 = (int(u64_b ^ char_a) & 1023) + 1 // #77
const stored77 = (int(copy77) & 1023) + 1 // #77
fn value_77() int { return (int(u64_b ^ char_a) & 1023) + 1 } // #77
fn from_copy_77() int { return (int(copy77) & 1023) + 1 } // #77
const copy78 = u64_a ^ size_b // #78
const size78 = (int(u64_a ^ size_b) & 1023) + 1 // #78
const stored78 = (int(copy78) & 1023) + 1 // #78
fn value_78() int { return (int(u64_a ^ size_b) & 1023) + 1 } // #78
fn from_copy_78() int { return (int(copy78) & 1023) + 1 } // #78
const copy79 = u64_b ^ size_a // #79
const size79 = (int(u64_b ^ size_a) & 1023) + 1 // #79
const stored79 = (int(copy79) & 1023) + 1 // #79
fn value_79() int { return (int(u64_b ^ size_a) & 1023) + 1 } // #79
fn from_copy_79() int { return (int(copy79) & 1023) + 1 } // #79
const copy80 = int_a ^ rune_b // #80
const size80 = (int(int_a ^ rune_b) & 1023) + 1 // #80
const stored80 = (int(copy80) & 1023) + 1 // #80
fn value_80() int { return (int(int_a ^ rune_b) & 1023) + 1 } // #80
fn from_copy_80() int { return (int(copy80) & 1023) + 1 } // #80
const copy81 = int_b ^ rune_a // #81
const size81 = (int(int_b ^ rune_a) & 1023) + 1 // #81
const stored81 = (int(copy81) & 1023) + 1 // #81
fn value_81() int { return (int(int_b ^ rune_a) & 1023) + 1 } // #81
fn from_copy_81() int { return (int(copy81) & 1023) + 1 } // #81
const copy82 = int_a ^ usize_b // #82
const size82 = (int(int_a ^ usize_b) & 1023) + 1 // #82
const stored82 = (int(copy82) & 1023) + 1 // #82
fn value_82() int { return (int(int_a ^ usize_b) & 1023) + 1 } // #82
fn from_copy_82() int { return (int(copy82) & 1023) + 1 } // #82
const copy83 = int_b ^ usize_a // #83
const size83 = (int(int_b ^ usize_a) & 1023) + 1 // #83
const stored83 = (int(copy83) & 1023) + 1 // #83
fn value_83() int { return (int(int_b ^ usize_a) & 1023) + 1 } // #83
fn from_copy_83() int { return (int(copy83) & 1023) + 1 } // #83
const copy84 = int_a ^ isize_b // #84
const size84 = (int(int_a ^ isize_b) & 1023) + 1 // #84
const stored84 = (int(copy84) & 1023) + 1 // #84
fn value_84() int { return (int(int_a ^ isize_b) & 1023) + 1 } // #84
fn from_copy_84() int { return (int(copy84) & 1023) + 1 } // #84
const copy85 = int_b ^ isize_a // #85
const size85 = (int(int_b ^ isize_a) & 1023) + 1 // #85
const stored85 = (int(copy85) & 1023) + 1 // #85
fn value_85() int { return (int(int_b ^ isize_a) & 1023) + 1 } // #85
fn from_copy_85() int { return (int(copy85) & 1023) + 1 } // #85
const copy86 = int_a ^ char_b // #86
const size86 = (int(int_a ^ char_b) & 1023) + 1 // #86
const stored86 = (int(copy86) & 1023) + 1 // #86
fn value_86() int { return (int(int_a ^ char_b) & 1023) + 1 } // #86
fn from_copy_86() int { return (int(copy86) & 1023) + 1 } // #86
const copy87 = int_b ^ char_a // #87
const size87 = (int(int_b ^ char_a) & 1023) + 1 // #87
const stored87 = (int(copy87) & 1023) + 1 // #87
fn value_87() int { return (int(int_b ^ char_a) & 1023) + 1 } // #87
fn from_copy_87() int { return (int(copy87) & 1023) + 1 } // #87
const copy88 = int_a ^ size_b // #88
const size88 = (int(int_a ^ size_b) & 1023) + 1 // #88
const stored88 = (int(copy88) & 1023) + 1 // #88
fn value_88() int { return (int(int_a ^ size_b) & 1023) + 1 } // #88
fn from_copy_88() int { return (int(copy88) & 1023) + 1 } // #88
const copy89 = int_b ^ size_a // #89
const size89 = (int(int_b ^ size_a) & 1023) + 1 // #89
const stored89 = (int(copy89) & 1023) + 1 // #89
fn value_89() int { return (int(int_b ^ size_a) & 1023) + 1 } // #89
fn from_copy_89() int { return (int(copy89) & 1023) + 1 } // #89
const copy90 = lit_a ^ rune_b // #90
const size90 = (int(lit_a ^ rune_b) & 1023) + 1 // #90
const stored90 = (int(copy90) & 1023) + 1 // #90
fn value_90() int { return (int(lit_a ^ rune_b) & 1023) + 1 } // #90
fn from_copy_90() int { return (int(copy90) & 1023) + 1 } // #90
const copy91 = lit_b ^ rune_a // #91
const size91 = (int(lit_b ^ rune_a) & 1023) + 1 // #91
const stored91 = (int(copy91) & 1023) + 1 // #91
fn value_91() int { return (int(lit_b ^ rune_a) & 1023) + 1 } // #91
fn from_copy_91() int { return (int(copy91) & 1023) + 1 } // #91
const copy92 = lit_a ^ usize_b // #92
const size92 = (int(lit_a ^ usize_b) & 1023) + 1 // #92
const stored92 = (int(copy92) & 1023) + 1 // #92
fn value_92() int { return (int(lit_a ^ usize_b) & 1023) + 1 } // #92
fn from_copy_92() int { return (int(copy92) & 1023) + 1 } // #92
const copy93 = lit_b ^ usize_a // #93
const size93 = (int(lit_b ^ usize_a) & 1023) + 1 // #93
const stored93 = (int(copy93) & 1023) + 1 // #93
fn value_93() int { return (int(lit_b ^ usize_a) & 1023) + 1 } // #93
fn from_copy_93() int { return (int(copy93) & 1023) + 1 } // #93
const copy94 = lit_a ^ isize_b // #94
const size94 = (int(lit_a ^ isize_b) & 1023) + 1 // #94
const stored94 = (int(copy94) & 1023) + 1 // #94
fn value_94() int { return (int(lit_a ^ isize_b) & 1023) + 1 } // #94
fn from_copy_94() int { return (int(copy94) & 1023) + 1 } // #94
const copy95 = lit_b ^ isize_a // #95
const size95 = (int(lit_b ^ isize_a) & 1023) + 1 // #95
const stored95 = (int(copy95) & 1023) + 1 // #95
fn value_95() int { return (int(lit_b ^ isize_a) & 1023) + 1 } // #95
fn from_copy_95() int { return (int(copy95) & 1023) + 1 } // #95
const copy96 = lit_a ^ char_b // #96
const size96 = (int(lit_a ^ char_b) & 1023) + 1 // #96
const stored96 = (int(copy96) & 1023) + 1 // #96
fn value_96() int { return (int(lit_a ^ char_b) & 1023) + 1 } // #96
fn from_copy_96() int { return (int(copy96) & 1023) + 1 } // #96
const copy97 = lit_b ^ char_a // #97
const size97 = (int(lit_b ^ char_a) & 1023) + 1 // #97
const stored97 = (int(copy97) & 1023) + 1 // #97
fn value_97() int { return (int(lit_b ^ char_a) & 1023) + 1 } // #97
fn from_copy_97() int { return (int(copy97) & 1023) + 1 } // #97
const copy98 = lit_a ^ size_b // #98
const size98 = (int(lit_a ^ size_b) & 1023) + 1 // #98
const stored98 = (int(copy98) & 1023) + 1 // #98
fn value_98() int { return (int(lit_a ^ size_b) & 1023) + 1 } // #98
fn from_copy_98() int { return (int(copy98) & 1023) + 1 } // #98
const copy99 = lit_b ^ size_a // #99
const size99 = (int(lit_b ^ size_a) & 1023) + 1 // #99
const stored99 = (int(copy99) & 1023) + 1 // #99
fn value_99() int { return (int(lit_b ^ size_a) & 1023) + 1 } // #99
fn from_copy_99() int { return (int(copy99) & 1023) + 1 } // #99
const copy100 = sum_a ^ rune_b // #100
const size100 = (int(sum_a ^ rune_b) & 1023) + 1 // #100
const stored100 = (int(copy100) & 1023) + 1 // #100
fn value_100() int { return (int(sum_a ^ rune_b) & 1023) + 1 } // #100
fn from_copy_100() int { return (int(copy100) & 1023) + 1 } // #100
const copy101 = sum_b ^ rune_a // #101
const size101 = (int(sum_b ^ rune_a) & 1023) + 1 // #101
const stored101 = (int(copy101) & 1023) + 1 // #101
fn value_101() int { return (int(sum_b ^ rune_a) & 1023) + 1 } // #101
fn from_copy_101() int { return (int(copy101) & 1023) + 1 } // #101
const copy102 = sum_a ^ usize_b // #102
const size102 = (int(sum_a ^ usize_b) & 1023) + 1 // #102
const stored102 = (int(copy102) & 1023) + 1 // #102
fn value_102() int { return (int(sum_a ^ usize_b) & 1023) + 1 } // #102
fn from_copy_102() int { return (int(copy102) & 1023) + 1 } // #102
const copy103 = sum_b ^ usize_a // #103
const size103 = (int(sum_b ^ usize_a) & 1023) + 1 // #103
const stored103 = (int(copy103) & 1023) + 1 // #103
fn value_103() int { return (int(sum_b ^ usize_a) & 1023) + 1 } // #103
fn from_copy_103() int { return (int(copy103) & 1023) + 1 } // #103
const copy104 = sum_a ^ isize_b // #104
const size104 = (int(sum_a ^ isize_b) & 1023) + 1 // #104
const stored104 = (int(copy104) & 1023) + 1 // #104
fn value_104() int { return (int(sum_a ^ isize_b) & 1023) + 1 } // #104
fn from_copy_104() int { return (int(copy104) & 1023) + 1 } // #104
const copy105 = sum_b ^ isize_a // #105
const size105 = (int(sum_b ^ isize_a) & 1023) + 1 // #105
const stored105 = (int(copy105) & 1023) + 1 // #105
fn value_105() int { return (int(sum_b ^ isize_a) & 1023) + 1 } // #105
fn from_copy_105() int { return (int(copy105) & 1023) + 1 } // #105
const copy106 = sum_a ^ char_b // #106
const size106 = (int(sum_a ^ char_b) & 1023) + 1 // #106
const stored106 = (int(copy106) & 1023) + 1 // #106
fn value_106() int { return (int(sum_a ^ char_b) & 1023) + 1 } // #106
fn from_copy_106() int { return (int(copy106) & 1023) + 1 } // #106
const copy107 = sum_b ^ char_a // #107
const size107 = (int(sum_b ^ char_a) & 1023) + 1 // #107
const stored107 = (int(copy107) & 1023) + 1 // #107
fn value_107() int { return (int(sum_b ^ char_a) & 1023) + 1 } // #107
fn from_copy_107() int { return (int(copy107) & 1023) + 1 } // #107
const copy108 = sum_a ^ size_b // #108
const size108 = (int(sum_a ^ size_b) & 1023) + 1 // #108
const stored108 = (int(copy108) & 1023) + 1 // #108
fn value_108() int { return (int(sum_a ^ size_b) & 1023) + 1 } // #108
fn from_copy_108() int { return (int(copy108) & 1023) + 1 } // #108
const copy109 = sum_b ^ size_a // #109
const size109 = (int(sum_b ^ size_a) & 1023) + 1 // #109
const stored109 = (int(copy109) & 1023) + 1 // #109
fn value_109() int { return (int(sum_b ^ size_a) & 1023) + 1 } // #109
fn from_copy_109() int { return (int(copy109) & 1023) + 1 } // #109
const copy110 = rune_a ^ i8_b // #110
const size110 = (int(rune_a ^ i8_b) & 1023) + 1 // #110
const stored110 = (int(copy110) & 1023) + 1 // #110
fn value_110() int { return (int(rune_a ^ i8_b) & 1023) + 1 } // #110
fn from_copy_110() int { return (int(copy110) & 1023) + 1 } // #110
const copy111 = rune_b ^ i8_a // #111
const size111 = (int(rune_b ^ i8_a) & 1023) + 1 // #111
const stored111 = (int(copy111) & 1023) + 1 // #111
fn value_111() int { return (int(rune_b ^ i8_a) & 1023) + 1 } // #111
fn from_copy_111() int { return (int(copy111) & 1023) + 1 } // #111
const copy112 = rune_a ^ u8_b // #112
const size112 = (int(rune_a ^ u8_b) & 1023) + 1 // #112
const stored112 = (int(copy112) & 1023) + 1 // #112
fn value_112() int { return (int(rune_a ^ u8_b) & 1023) + 1 } // #112
fn from_copy_112() int { return (int(copy112) & 1023) + 1 } // #112
const copy113 = rune_b ^ u8_a // #113
const size113 = (int(rune_b ^ u8_a) & 1023) + 1 // #113
const stored113 = (int(copy113) & 1023) + 1 // #113
fn value_113() int { return (int(rune_b ^ u8_a) & 1023) + 1 } // #113
fn from_copy_113() int { return (int(copy113) & 1023) + 1 } // #113
const copy114 = rune_a ^ i16_b // #114
const size114 = (int(rune_a ^ i16_b) & 1023) + 1 // #114
const stored114 = (int(copy114) & 1023) + 1 // #114
fn value_114() int { return (int(rune_a ^ i16_b) & 1023) + 1 } // #114
fn from_copy_114() int { return (int(copy114) & 1023) + 1 } // #114
const copy115 = rune_b ^ i16_a // #115
const size115 = (int(rune_b ^ i16_a) & 1023) + 1 // #115
const stored115 = (int(copy115) & 1023) + 1 // #115
fn value_115() int { return (int(rune_b ^ i16_a) & 1023) + 1 } // #115
fn from_copy_115() int { return (int(copy115) & 1023) + 1 } // #115
const copy116 = rune_a ^ u16_b // #116
const size116 = (int(rune_a ^ u16_b) & 1023) + 1 // #116
const stored116 = (int(copy116) & 1023) + 1 // #116
fn value_116() int { return (int(rune_a ^ u16_b) & 1023) + 1 } // #116
fn from_copy_116() int { return (int(copy116) & 1023) + 1 } // #116
const copy117 = rune_b ^ u16_a // #117
const size117 = (int(rune_b ^ u16_a) & 1023) + 1 // #117
const stored117 = (int(copy117) & 1023) + 1 // #117
fn value_117() int { return (int(rune_b ^ u16_a) & 1023) + 1 } // #117
fn from_copy_117() int { return (int(copy117) & 1023) + 1 } // #117
const copy118 = rune_a ^ i32_b // #118
const size118 = (int(rune_a ^ i32_b) & 1023) + 1 // #118
const stored118 = (int(copy118) & 1023) + 1 // #118
fn value_118() int { return (int(rune_a ^ i32_b) & 1023) + 1 } // #118
fn from_copy_118() int { return (int(copy118) & 1023) + 1 } // #118
const copy119 = rune_b ^ i32_a // #119
const size119 = (int(rune_b ^ i32_a) & 1023) + 1 // #119
const stored119 = (int(copy119) & 1023) + 1 // #119
fn value_119() int { return (int(rune_b ^ i32_a) & 1023) + 1 } // #119
fn from_copy_119() int { return (int(copy119) & 1023) + 1 } // #119
const copy120 = rune_a ^ u32_b // #120
const size120 = (int(rune_a ^ u32_b) & 1023) + 1 // #120
const stored120 = (int(copy120) & 1023) + 1 // #120
fn value_120() int { return (int(rune_a ^ u32_b) & 1023) + 1 } // #120
fn from_copy_120() int { return (int(copy120) & 1023) + 1 } // #120
const copy121 = rune_b ^ u32_a // #121
const size121 = (int(rune_b ^ u32_a) & 1023) + 1 // #121
const stored121 = (int(copy121) & 1023) + 1 // #121
fn value_121() int { return (int(rune_b ^ u32_a) & 1023) + 1 } // #121
fn from_copy_121() int { return (int(copy121) & 1023) + 1 } // #121
const copy122 = rune_a ^ i64_b // #122
const size122 = (int(rune_a ^ i64_b) & 1023) + 1 // #122
const stored122 = (int(copy122) & 1023) + 1 // #122
fn value_122() int { return (int(rune_a ^ i64_b) & 1023) + 1 } // #122
fn from_copy_122() int { return (int(copy122) & 1023) + 1 } // #122
const copy123 = rune_b ^ i64_a // #123
const size123 = (int(rune_b ^ i64_a) & 1023) + 1 // #123
const stored123 = (int(copy123) & 1023) + 1 // #123
fn value_123() int { return (int(rune_b ^ i64_a) & 1023) + 1 } // #123
fn from_copy_123() int { return (int(copy123) & 1023) + 1 } // #123
const copy124 = rune_a ^ u64_b // #124
const size124 = (int(rune_a ^ u64_b) & 1023) + 1 // #124
const stored124 = (int(copy124) & 1023) + 1 // #124
fn value_124() int { return (int(rune_a ^ u64_b) & 1023) + 1 } // #124
fn from_copy_124() int { return (int(copy124) & 1023) + 1 } // #124
const copy125 = rune_b ^ u64_a // #125
const size125 = (int(rune_b ^ u64_a) & 1023) + 1 // #125
const stored125 = (int(copy125) & 1023) + 1 // #125
fn value_125() int { return (int(rune_b ^ u64_a) & 1023) + 1 } // #125
fn from_copy_125() int { return (int(copy125) & 1023) + 1 } // #125
const copy126 = rune_a ^ int_b // #126
const size126 = (int(rune_a ^ int_b) & 1023) + 1 // #126
const stored126 = (int(copy126) & 1023) + 1 // #126
fn value_126() int { return (int(rune_a ^ int_b) & 1023) + 1 } // #126
fn from_copy_126() int { return (int(copy126) & 1023) + 1 } // #126
const copy127 = rune_b ^ int_a // #127
const size127 = (int(rune_b ^ int_a) & 1023) + 1 // #127
const stored127 = (int(copy127) & 1023) + 1 // #127
fn value_127() int { return (int(rune_b ^ int_a) & 1023) + 1 } // #127
fn from_copy_127() int { return (int(copy127) & 1023) + 1 } // #127
const copy128 = rune_a ^ lit_b // #128
const size128 = (int(rune_a ^ lit_b) & 1023) + 1 // #128
const stored128 = (int(copy128) & 1023) + 1 // #128
fn value_128() int { return (int(rune_a ^ lit_b) & 1023) + 1 } // #128
fn from_copy_128() int { return (int(copy128) & 1023) + 1 } // #128
const copy129 = rune_b ^ lit_a // #129
const size129 = (int(rune_b ^ lit_a) & 1023) + 1 // #129
const stored129 = (int(copy129) & 1023) + 1 // #129
fn value_129() int { return (int(rune_b ^ lit_a) & 1023) + 1 } // #129
fn from_copy_129() int { return (int(copy129) & 1023) + 1 } // #129
const copy130 = rune_a ^ sum_b // #130
const size130 = (int(rune_a ^ sum_b) & 1023) + 1 // #130
const stored130 = (int(copy130) & 1023) + 1 // #130
fn value_130() int { return (int(rune_a ^ sum_b) & 1023) + 1 } // #130
fn from_copy_130() int { return (int(copy130) & 1023) + 1 } // #130
const copy131 = rune_b ^ sum_a // #131
const size131 = (int(rune_b ^ sum_a) & 1023) + 1 // #131
const stored131 = (int(copy131) & 1023) + 1 // #131
fn value_131() int { return (int(rune_b ^ sum_a) & 1023) + 1 } // #131
fn from_copy_131() int { return (int(copy131) & 1023) + 1 } // #131
const copy132 = rune_a ^ rune_b // #132
const size132 = (int(rune_a ^ rune_b) & 1023) + 1 // #132
const stored132 = (int(copy132) & 1023) + 1 // #132
fn value_132() int { return (int(rune_a ^ rune_b) & 1023) + 1 } // #132
fn from_copy_132() int { return (int(copy132) & 1023) + 1 } // #132
const copy133 = rune_b ^ rune_a // #133
const size133 = (int(rune_b ^ rune_a) & 1023) + 1 // #133
const stored133 = (int(copy133) & 1023) + 1 // #133
fn value_133() int { return (int(rune_b ^ rune_a) & 1023) + 1 } // #133
fn from_copy_133() int { return (int(copy133) & 1023) + 1 } // #133
const copy134 = rune_a ^ usize_b // #134
const size134 = (int(rune_a ^ usize_b) & 1023) + 1 // #134
const stored134 = (int(copy134) & 1023) + 1 // #134
fn value_134() int { return (int(rune_a ^ usize_b) & 1023) + 1 } // #134
fn from_copy_134() int { return (int(copy134) & 1023) + 1 } // #134
const copy135 = rune_b ^ usize_a // #135
const size135 = (int(rune_b ^ usize_a) & 1023) + 1 // #135
const stored135 = (int(copy135) & 1023) + 1 // #135
fn value_135() int { return (int(rune_b ^ usize_a) & 1023) + 1 } // #135
fn from_copy_135() int { return (int(copy135) & 1023) + 1 } // #135
const copy136 = rune_a ^ isize_b // #136
const size136 = (int(rune_a ^ isize_b) & 1023) + 1 // #136
const stored136 = (int(copy136) & 1023) + 1 // #136
fn value_136() int { return (int(rune_a ^ isize_b) & 1023) + 1 } // #136
fn from_copy_136() int { return (int(copy136) & 1023) + 1 } // #136
const copy137 = rune_b ^ isize_a // #137
const size137 = (int(rune_b ^ isize_a) & 1023) + 1 // #137
const stored137 = (int(copy137) & 1023) + 1 // #137
fn value_137() int { return (int(rune_b ^ isize_a) & 1023) + 1 } // #137
fn from_copy_137() int { return (int(copy137) & 1023) + 1 } // #137
const copy138 = rune_a ^ char_b // #138
const size138 = (int(rune_a ^ char_b) & 1023) + 1 // #138
const stored138 = (int(copy138) & 1023) + 1 // #138
fn value_138() int { return (int(rune_a ^ char_b) & 1023) + 1 } // #138
fn from_copy_138() int { return (int(copy138) & 1023) + 1 } // #138
const copy139 = rune_b ^ char_a // #139
const size139 = (int(rune_b ^ char_a) & 1023) + 1 // #139
const stored139 = (int(copy139) & 1023) + 1 // #139
fn value_139() int { return (int(rune_b ^ char_a) & 1023) + 1 } // #139
fn from_copy_139() int { return (int(copy139) & 1023) + 1 } // #139
const copy140 = rune_a ^ size_b // #140
const size140 = (int(rune_a ^ size_b) & 1023) + 1 // #140
const stored140 = (int(copy140) & 1023) + 1 // #140
fn value_140() int { return (int(rune_a ^ size_b) & 1023) + 1 } // #140
fn from_copy_140() int { return (int(copy140) & 1023) + 1 } // #140
const copy141 = rune_b ^ size_a // #141
const size141 = (int(rune_b ^ size_a) & 1023) + 1 // #141
const stored141 = (int(copy141) & 1023) + 1 // #141
fn value_141() int { return (int(rune_b ^ size_a) & 1023) + 1 } // #141
fn from_copy_141() int { return (int(copy141) & 1023) + 1 } // #141
const copy142 = usize_a ^ i8_b // #142
const size142 = (int(usize_a ^ i8_b) & 1023) + 1 // #142
const stored142 = (int(copy142) & 1023) + 1 // #142
fn value_142() int { return (int(usize_a ^ i8_b) & 1023) + 1 } // #142
fn from_copy_142() int { return (int(copy142) & 1023) + 1 } // #142
const copy143 = usize_b ^ i8_a // #143
const size143 = (int(usize_b ^ i8_a) & 1023) + 1 // #143
const stored143 = (int(copy143) & 1023) + 1 // #143
fn value_143() int { return (int(usize_b ^ i8_a) & 1023) + 1 } // #143
fn from_copy_143() int { return (int(copy143) & 1023) + 1 } // #143
const copy144 = usize_a ^ u8_b // #144
const size144 = (int(usize_a ^ u8_b) & 1023) + 1 // #144
const stored144 = (int(copy144) & 1023) + 1 // #144
fn value_144() int { return (int(usize_a ^ u8_b) & 1023) + 1 } // #144
fn from_copy_144() int { return (int(copy144) & 1023) + 1 } // #144
const copy145 = usize_b ^ u8_a // #145
const size145 = (int(usize_b ^ u8_a) & 1023) + 1 // #145
const stored145 = (int(copy145) & 1023) + 1 // #145
fn value_145() int { return (int(usize_b ^ u8_a) & 1023) + 1 } // #145
fn from_copy_145() int { return (int(copy145) & 1023) + 1 } // #145
const copy146 = usize_a ^ i16_b // #146
const size146 = (int(usize_a ^ i16_b) & 1023) + 1 // #146
const stored146 = (int(copy146) & 1023) + 1 // #146
fn value_146() int { return (int(usize_a ^ i16_b) & 1023) + 1 } // #146
fn from_copy_146() int { return (int(copy146) & 1023) + 1 } // #146
const copy147 = usize_b ^ i16_a // #147
const size147 = (int(usize_b ^ i16_a) & 1023) + 1 // #147
const stored147 = (int(copy147) & 1023) + 1 // #147
fn value_147() int { return (int(usize_b ^ i16_a) & 1023) + 1 } // #147
fn from_copy_147() int { return (int(copy147) & 1023) + 1 } // #147
const copy148 = usize_a ^ u16_b // #148
const size148 = (int(usize_a ^ u16_b) & 1023) + 1 // #148
const stored148 = (int(copy148) & 1023) + 1 // #148
fn value_148() int { return (int(usize_a ^ u16_b) & 1023) + 1 } // #148
fn from_copy_148() int { return (int(copy148) & 1023) + 1 } // #148
const copy149 = usize_b ^ u16_a // #149
const size149 = (int(usize_b ^ u16_a) & 1023) + 1 // #149
const stored149 = (int(copy149) & 1023) + 1 // #149
fn value_149() int { return (int(usize_b ^ u16_a) & 1023) + 1 } // #149
fn from_copy_149() int { return (int(copy149) & 1023) + 1 } // #149
const copy150 = usize_a ^ i32_b // #150
const size150 = (int(usize_a ^ i32_b) & 1023) + 1 // #150
const stored150 = (int(copy150) & 1023) + 1 // #150
fn value_150() int { return (int(usize_a ^ i32_b) & 1023) + 1 } // #150
fn from_copy_150() int { return (int(copy150) & 1023) + 1 } // #150
const copy151 = usize_b ^ i32_a // #151
const size151 = (int(usize_b ^ i32_a) & 1023) + 1 // #151
const stored151 = (int(copy151) & 1023) + 1 // #151
fn value_151() int { return (int(usize_b ^ i32_a) & 1023) + 1 } // #151
fn from_copy_151() int { return (int(copy151) & 1023) + 1 } // #151
const copy152 = usize_a ^ u32_b // #152
const size152 = (int(usize_a ^ u32_b) & 1023) + 1 // #152
const stored152 = (int(copy152) & 1023) + 1 // #152
fn value_152() int { return (int(usize_a ^ u32_b) & 1023) + 1 } // #152
fn from_copy_152() int { return (int(copy152) & 1023) + 1 } // #152
const copy153 = usize_b ^ u32_a // #153
const size153 = (int(usize_b ^ u32_a) & 1023) + 1 // #153
const stored153 = (int(copy153) & 1023) + 1 // #153
fn value_153() int { return (int(usize_b ^ u32_a) & 1023) + 1 } // #153
fn from_copy_153() int { return (int(copy153) & 1023) + 1 } // #153
const copy154 = usize_a ^ i64_b // #154
const size154 = (int(usize_a ^ i64_b) & 1023) + 1 // #154
const stored154 = (int(copy154) & 1023) + 1 // #154
fn value_154() int { return (int(usize_a ^ i64_b) & 1023) + 1 } // #154
fn from_copy_154() int { return (int(copy154) & 1023) + 1 } // #154
const copy155 = usize_b ^ i64_a // #155
const size155 = (int(usize_b ^ i64_a) & 1023) + 1 // #155
const stored155 = (int(copy155) & 1023) + 1 // #155
fn value_155() int { return (int(usize_b ^ i64_a) & 1023) + 1 } // #155
fn from_copy_155() int { return (int(copy155) & 1023) + 1 } // #155
const copy156 = usize_a ^ u64_b // #156
const size156 = (int(usize_a ^ u64_b) & 1023) + 1 // #156
const stored156 = (int(copy156) & 1023) + 1 // #156
fn value_156() int { return (int(usize_a ^ u64_b) & 1023) + 1 } // #156
fn from_copy_156() int { return (int(copy156) & 1023) + 1 } // #156
const copy157 = usize_b ^ u64_a // #157
const size157 = (int(usize_b ^ u64_a) & 1023) + 1 // #157
const stored157 = (int(copy157) & 1023) + 1 // #157
fn value_157() int { return (int(usize_b ^ u64_a) & 1023) + 1 } // #157
fn from_copy_157() int { return (int(copy157) & 1023) + 1 } // #157
const copy158 = usize_a ^ int_b // #158
const size158 = (int(usize_a ^ int_b) & 1023) + 1 // #158
const stored158 = (int(copy158) & 1023) + 1 // #158
fn value_158() int { return (int(usize_a ^ int_b) & 1023) + 1 } // #158
fn from_copy_158() int { return (int(copy158) & 1023) + 1 } // #158
const copy159 = usize_b ^ int_a // #159
const size159 = (int(usize_b ^ int_a) & 1023) + 1 // #159
const stored159 = (int(copy159) & 1023) + 1 // #159
fn value_159() int { return (int(usize_b ^ int_a) & 1023) + 1 } // #159
fn from_copy_159() int { return (int(copy159) & 1023) + 1 } // #159
const copy160 = usize_a ^ lit_b // #160
const size160 = (int(usize_a ^ lit_b) & 1023) + 1 // #160
const stored160 = (int(copy160) & 1023) + 1 // #160
fn value_160() int { return (int(usize_a ^ lit_b) & 1023) + 1 } // #160
fn from_copy_160() int { return (int(copy160) & 1023) + 1 } // #160
const copy161 = usize_b ^ lit_a // #161
const size161 = (int(usize_b ^ lit_a) & 1023) + 1 // #161
const stored161 = (int(copy161) & 1023) + 1 // #161
fn value_161() int { return (int(usize_b ^ lit_a) & 1023) + 1 } // #161
fn from_copy_161() int { return (int(copy161) & 1023) + 1 } // #161
const copy162 = usize_a ^ sum_b // #162
const size162 = (int(usize_a ^ sum_b) & 1023) + 1 // #162
const stored162 = (int(copy162) & 1023) + 1 // #162
fn value_162() int { return (int(usize_a ^ sum_b) & 1023) + 1 } // #162
fn from_copy_162() int { return (int(copy162) & 1023) + 1 } // #162
const copy163 = usize_b ^ sum_a // #163
const size163 = (int(usize_b ^ sum_a) & 1023) + 1 // #163
const stored163 = (int(copy163) & 1023) + 1 // #163
fn value_163() int { return (int(usize_b ^ sum_a) & 1023) + 1 } // #163
fn from_copy_163() int { return (int(copy163) & 1023) + 1 } // #163
const copy164 = usize_a ^ rune_b // #164
const size164 = (int(usize_a ^ rune_b) & 1023) + 1 // #164
const stored164 = (int(copy164) & 1023) + 1 // #164
fn value_164() int { return (int(usize_a ^ rune_b) & 1023) + 1 } // #164
fn from_copy_164() int { return (int(copy164) & 1023) + 1 } // #164
const copy165 = usize_b ^ rune_a // #165
const size165 = (int(usize_b ^ rune_a) & 1023) + 1 // #165
const stored165 = (int(copy165) & 1023) + 1 // #165
fn value_165() int { return (int(usize_b ^ rune_a) & 1023) + 1 } // #165
fn from_copy_165() int { return (int(copy165) & 1023) + 1 } // #165
const copy166 = usize_a ^ usize_b // #166
const size166 = (int(usize_a ^ usize_b) & 1023) + 1 // #166
const stored166 = (int(copy166) & 1023) + 1 // #166
fn value_166() int { return (int(usize_a ^ usize_b) & 1023) + 1 } // #166
fn from_copy_166() int { return (int(copy166) & 1023) + 1 } // #166
const copy167 = usize_b ^ usize_a // #167
const size167 = (int(usize_b ^ usize_a) & 1023) + 1 // #167
const stored167 = (int(copy167) & 1023) + 1 // #167
fn value_167() int { return (int(usize_b ^ usize_a) & 1023) + 1 } // #167
fn from_copy_167() int { return (int(copy167) & 1023) + 1 } // #167
const copy168 = usize_a ^ isize_b // #168
const size168 = (int(usize_a ^ isize_b) & 1023) + 1 // #168
const stored168 = (int(copy168) & 1023) + 1 // #168
fn value_168() int { return (int(usize_a ^ isize_b) & 1023) + 1 } // #168
fn from_copy_168() int { return (int(copy168) & 1023) + 1 } // #168
const copy169 = usize_b ^ isize_a // #169
const size169 = (int(usize_b ^ isize_a) & 1023) + 1 // #169
const stored169 = (int(copy169) & 1023) + 1 // #169
fn value_169() int { return (int(usize_b ^ isize_a) & 1023) + 1 } // #169
fn from_copy_169() int { return (int(copy169) & 1023) + 1 } // #169
const copy170 = usize_a ^ char_b // #170
const size170 = (int(usize_a ^ char_b) & 1023) + 1 // #170
const stored170 = (int(copy170) & 1023) + 1 // #170
fn value_170() int { return (int(usize_a ^ char_b) & 1023) + 1 } // #170
fn from_copy_170() int { return (int(copy170) & 1023) + 1 } // #170
const copy171 = usize_b ^ char_a // #171
const size171 = (int(usize_b ^ char_a) & 1023) + 1 // #171
const stored171 = (int(copy171) & 1023) + 1 // #171
fn value_171() int { return (int(usize_b ^ char_a) & 1023) + 1 } // #171
fn from_copy_171() int { return (int(copy171) & 1023) + 1 } // #171
const copy172 = usize_a ^ size_b // #172
const size172 = (int(usize_a ^ size_b) & 1023) + 1 // #172
const stored172 = (int(copy172) & 1023) + 1 // #172
fn value_172() int { return (int(usize_a ^ size_b) & 1023) + 1 } // #172
fn from_copy_172() int { return (int(copy172) & 1023) + 1 } // #172
const copy173 = usize_b ^ size_a // #173
const size173 = (int(usize_b ^ size_a) & 1023) + 1 // #173
const stored173 = (int(copy173) & 1023) + 1 // #173
fn value_173() int { return (int(usize_b ^ size_a) & 1023) + 1 } // #173
fn from_copy_173() int { return (int(copy173) & 1023) + 1 } // #173
const copy174 = isize_a ^ i8_b // #174
const size174 = (int(isize_a ^ i8_b) & 1023) + 1 // #174
const stored174 = (int(copy174) & 1023) + 1 // #174
fn value_174() int { return (int(isize_a ^ i8_b) & 1023) + 1 } // #174
fn from_copy_174() int { return (int(copy174) & 1023) + 1 } // #174
const copy175 = isize_b ^ i8_a // #175
const size175 = (int(isize_b ^ i8_a) & 1023) + 1 // #175
const stored175 = (int(copy175) & 1023) + 1 // #175
fn value_175() int { return (int(isize_b ^ i8_a) & 1023) + 1 } // #175
fn from_copy_175() int { return (int(copy175) & 1023) + 1 } // #175
const copy176 = isize_a ^ u8_b // #176
const size176 = (int(isize_a ^ u8_b) & 1023) + 1 // #176
const stored176 = (int(copy176) & 1023) + 1 // #176
fn value_176() int { return (int(isize_a ^ u8_b) & 1023) + 1 } // #176
fn from_copy_176() int { return (int(copy176) & 1023) + 1 } // #176
const copy177 = isize_b ^ u8_a // #177
const size177 = (int(isize_b ^ u8_a) & 1023) + 1 // #177
const stored177 = (int(copy177) & 1023) + 1 // #177
fn value_177() int { return (int(isize_b ^ u8_a) & 1023) + 1 } // #177
fn from_copy_177() int { return (int(copy177) & 1023) + 1 } // #177
const copy178 = isize_a ^ i16_b // #178
const size178 = (int(isize_a ^ i16_b) & 1023) + 1 // #178
const stored178 = (int(copy178) & 1023) + 1 // #178
fn value_178() int { return (int(isize_a ^ i16_b) & 1023) + 1 } // #178
fn from_copy_178() int { return (int(copy178) & 1023) + 1 } // #178
const copy179 = isize_b ^ i16_a // #179
const size179 = (int(isize_b ^ i16_a) & 1023) + 1 // #179
const stored179 = (int(copy179) & 1023) + 1 // #179
fn value_179() int { return (int(isize_b ^ i16_a) & 1023) + 1 } // #179
fn from_copy_179() int { return (int(copy179) & 1023) + 1 } // #179
const copy180 = isize_a ^ u16_b // #180
const size180 = (int(isize_a ^ u16_b) & 1023) + 1 // #180
const stored180 = (int(copy180) & 1023) + 1 // #180
fn value_180() int { return (int(isize_a ^ u16_b) & 1023) + 1 } // #180
fn from_copy_180() int { return (int(copy180) & 1023) + 1 } // #180
const copy181 = isize_b ^ u16_a // #181
const size181 = (int(isize_b ^ u16_a) & 1023) + 1 // #181
const stored181 = (int(copy181) & 1023) + 1 // #181
fn value_181() int { return (int(isize_b ^ u16_a) & 1023) + 1 } // #181
fn from_copy_181() int { return (int(copy181) & 1023) + 1 } // #181
const copy182 = isize_a ^ i32_b // #182
const size182 = (int(isize_a ^ i32_b) & 1023) + 1 // #182
const stored182 = (int(copy182) & 1023) + 1 // #182
fn value_182() int { return (int(isize_a ^ i32_b) & 1023) + 1 } // #182
fn from_copy_182() int { return (int(copy182) & 1023) + 1 } // #182
const copy183 = isize_b ^ i32_a // #183
const size183 = (int(isize_b ^ i32_a) & 1023) + 1 // #183
const stored183 = (int(copy183) & 1023) + 1 // #183
fn value_183() int { return (int(isize_b ^ i32_a) & 1023) + 1 } // #183
fn from_copy_183() int { return (int(copy183) & 1023) + 1 } // #183
const copy184 = isize_a ^ u32_b // #184
const size184 = (int(isize_a ^ u32_b) & 1023) + 1 // #184
const stored184 = (int(copy184) & 1023) + 1 // #184
fn value_184() int { return (int(isize_a ^ u32_b) & 1023) + 1 } // #184
fn from_copy_184() int { return (int(copy184) & 1023) + 1 } // #184
const copy185 = isize_b ^ u32_a // #185
const size185 = (int(isize_b ^ u32_a) & 1023) + 1 // #185
const stored185 = (int(copy185) & 1023) + 1 // #185
fn value_185() int { return (int(isize_b ^ u32_a) & 1023) + 1 } // #185
fn from_copy_185() int { return (int(copy185) & 1023) + 1 } // #185
const copy186 = isize_a ^ i64_b // #186
const size186 = (int(isize_a ^ i64_b) & 1023) + 1 // #186
const stored186 = (int(copy186) & 1023) + 1 // #186
fn value_186() int { return (int(isize_a ^ i64_b) & 1023) + 1 } // #186
fn from_copy_186() int { return (int(copy186) & 1023) + 1 } // #186
const copy187 = isize_b ^ i64_a // #187
const size187 = (int(isize_b ^ i64_a) & 1023) + 1 // #187
const stored187 = (int(copy187) & 1023) + 1 // #187
fn value_187() int { return (int(isize_b ^ i64_a) & 1023) + 1 } // #187
fn from_copy_187() int { return (int(copy187) & 1023) + 1 } // #187
const copy188 = isize_a ^ u64_b // #188
const size188 = (int(isize_a ^ u64_b) & 1023) + 1 // #188
const stored188 = (int(copy188) & 1023) + 1 // #188
fn value_188() int { return (int(isize_a ^ u64_b) & 1023) + 1 } // #188
fn from_copy_188() int { return (int(copy188) & 1023) + 1 } // #188
const copy189 = isize_b ^ u64_a // #189
const size189 = (int(isize_b ^ u64_a) & 1023) + 1 // #189
const stored189 = (int(copy189) & 1023) + 1 // #189
fn value_189() int { return (int(isize_b ^ u64_a) & 1023) + 1 } // #189
fn from_copy_189() int { return (int(copy189) & 1023) + 1 } // #189
const copy190 = isize_a ^ int_b // #190
const size190 = (int(isize_a ^ int_b) & 1023) + 1 // #190
const stored190 = (int(copy190) & 1023) + 1 // #190
fn value_190() int { return (int(isize_a ^ int_b) & 1023) + 1 } // #190
fn from_copy_190() int { return (int(copy190) & 1023) + 1 } // #190
const copy191 = isize_b ^ int_a // #191
const size191 = (int(isize_b ^ int_a) & 1023) + 1 // #191
const stored191 = (int(copy191) & 1023) + 1 // #191
fn value_191() int { return (int(isize_b ^ int_a) & 1023) + 1 } // #191
fn from_copy_191() int { return (int(copy191) & 1023) + 1 } // #191
const copy192 = isize_a ^ lit_b // #192
const size192 = (int(isize_a ^ lit_b) & 1023) + 1 // #192
const stored192 = (int(copy192) & 1023) + 1 // #192
fn value_192() int { return (int(isize_a ^ lit_b) & 1023) + 1 } // #192
fn from_copy_192() int { return (int(copy192) & 1023) + 1 } // #192
const copy193 = isize_b ^ lit_a // #193
const size193 = (int(isize_b ^ lit_a) & 1023) + 1 // #193
const stored193 = (int(copy193) & 1023) + 1 // #193
fn value_193() int { return (int(isize_b ^ lit_a) & 1023) + 1 } // #193
fn from_copy_193() int { return (int(copy193) & 1023) + 1 } // #193
const copy194 = isize_a ^ sum_b // #194
const size194 = (int(isize_a ^ sum_b) & 1023) + 1 // #194
const stored194 = (int(copy194) & 1023) + 1 // #194
fn value_194() int { return (int(isize_a ^ sum_b) & 1023) + 1 } // #194
fn from_copy_194() int { return (int(copy194) & 1023) + 1 } // #194
const copy195 = isize_b ^ sum_a // #195
const size195 = (int(isize_b ^ sum_a) & 1023) + 1 // #195
const stored195 = (int(copy195) & 1023) + 1 // #195
fn value_195() int { return (int(isize_b ^ sum_a) & 1023) + 1 } // #195
fn from_copy_195() int { return (int(copy195) & 1023) + 1 } // #195
const copy196 = isize_a ^ rune_b // #196
const size196 = (int(isize_a ^ rune_b) & 1023) + 1 // #196
const stored196 = (int(copy196) & 1023) + 1 // #196
fn value_196() int { return (int(isize_a ^ rune_b) & 1023) + 1 } // #196
fn from_copy_196() int { return (int(copy196) & 1023) + 1 } // #196
const copy197 = isize_b ^ rune_a // #197
const size197 = (int(isize_b ^ rune_a) & 1023) + 1 // #197
const stored197 = (int(copy197) & 1023) + 1 // #197
fn value_197() int { return (int(isize_b ^ rune_a) & 1023) + 1 } // #197
fn from_copy_197() int { return (int(copy197) & 1023) + 1 } // #197
const copy198 = isize_a ^ usize_b // #198
const size198 = (int(isize_a ^ usize_b) & 1023) + 1 // #198
const stored198 = (int(copy198) & 1023) + 1 // #198
fn value_198() int { return (int(isize_a ^ usize_b) & 1023) + 1 } // #198
fn from_copy_198() int { return (int(copy198) & 1023) + 1 } // #198
const copy199 = isize_b ^ usize_a // #199
const size199 = (int(isize_b ^ usize_a) & 1023) + 1 // #199
const stored199 = (int(copy199) & 1023) + 1 // #199
fn value_199() int { return (int(isize_b ^ usize_a) & 1023) + 1 } // #199
fn from_copy_199() int { return (int(copy199) & 1023) + 1 } // #199
const copy200 = isize_a ^ isize_b // #200
const size200 = (int(isize_a ^ isize_b) & 1023) + 1 // #200
const stored200 = (int(copy200) & 1023) + 1 // #200
fn value_200() int { return (int(isize_a ^ isize_b) & 1023) + 1 } // #200
fn from_copy_200() int { return (int(copy200) & 1023) + 1 } // #200
const copy201 = isize_b ^ isize_a // #201
const size201 = (int(isize_b ^ isize_a) & 1023) + 1 // #201
const stored201 = (int(copy201) & 1023) + 1 // #201
fn value_201() int { return (int(isize_b ^ isize_a) & 1023) + 1 } // #201
fn from_copy_201() int { return (int(copy201) & 1023) + 1 } // #201
const copy202 = isize_a ^ char_b // #202
const size202 = (int(isize_a ^ char_b) & 1023) + 1 // #202
const stored202 = (int(copy202) & 1023) + 1 // #202
fn value_202() int { return (int(isize_a ^ char_b) & 1023) + 1 } // #202
fn from_copy_202() int { return (int(copy202) & 1023) + 1 } // #202
const copy203 = isize_b ^ char_a // #203
const size203 = (int(isize_b ^ char_a) & 1023) + 1 // #203
const stored203 = (int(copy203) & 1023) + 1 // #203
fn value_203() int { return (int(isize_b ^ char_a) & 1023) + 1 } // #203
fn from_copy_203() int { return (int(copy203) & 1023) + 1 } // #203
const copy204 = isize_a ^ size_b // #204
const size204 = (int(isize_a ^ size_b) & 1023) + 1 // #204
const stored204 = (int(copy204) & 1023) + 1 // #204
fn value_204() int { return (int(isize_a ^ size_b) & 1023) + 1 } // #204
fn from_copy_204() int { return (int(copy204) & 1023) + 1 } // #204
const copy205 = isize_b ^ size_a // #205
const size205 = (int(isize_b ^ size_a) & 1023) + 1 // #205
const stored205 = (int(copy205) & 1023) + 1 // #205
fn value_205() int { return (int(isize_b ^ size_a) & 1023) + 1 } // #205
fn from_copy_205() int { return (int(copy205) & 1023) + 1 } // #205
const copy206 = char_a ^ i8_b // #206
const size206 = (int(char_a ^ i8_b) & 1023) + 1 // #206
const stored206 = (int(copy206) & 1023) + 1 // #206
fn value_206() int { return (int(char_a ^ i8_b) & 1023) + 1 } // #206
fn from_copy_206() int { return (int(copy206) & 1023) + 1 } // #206
const copy207 = char_b ^ i8_a // #207
const size207 = (int(char_b ^ i8_a) & 1023) + 1 // #207
const stored207 = (int(copy207) & 1023) + 1 // #207
fn value_207() int { return (int(char_b ^ i8_a) & 1023) + 1 } // #207
fn from_copy_207() int { return (int(copy207) & 1023) + 1 } // #207
const copy208 = char_a ^ u8_b // #208
const size208 = (int(char_a ^ u8_b) & 1023) + 1 // #208
const stored208 = (int(copy208) & 1023) + 1 // #208
fn value_208() int { return (int(char_a ^ u8_b) & 1023) + 1 } // #208
fn from_copy_208() int { return (int(copy208) & 1023) + 1 } // #208
const copy209 = char_b ^ u8_a // #209
const size209 = (int(char_b ^ u8_a) & 1023) + 1 // #209
const stored209 = (int(copy209) & 1023) + 1 // #209
fn value_209() int { return (int(char_b ^ u8_a) & 1023) + 1 } // #209
fn from_copy_209() int { return (int(copy209) & 1023) + 1 } // #209
const copy210 = char_a ^ i16_b // #210
const size210 = (int(char_a ^ i16_b) & 1023) + 1 // #210
const stored210 = (int(copy210) & 1023) + 1 // #210
fn value_210() int { return (int(char_a ^ i16_b) & 1023) + 1 } // #210
fn from_copy_210() int { return (int(copy210) & 1023) + 1 } // #210
const copy211 = char_b ^ i16_a // #211
const size211 = (int(char_b ^ i16_a) & 1023) + 1 // #211
const stored211 = (int(copy211) & 1023) + 1 // #211
fn value_211() int { return (int(char_b ^ i16_a) & 1023) + 1 } // #211
fn from_copy_211() int { return (int(copy211) & 1023) + 1 } // #211
const copy212 = char_a ^ u16_b // #212
const size212 = (int(char_a ^ u16_b) & 1023) + 1 // #212
const stored212 = (int(copy212) & 1023) + 1 // #212
fn value_212() int { return (int(char_a ^ u16_b) & 1023) + 1 } // #212
fn from_copy_212() int { return (int(copy212) & 1023) + 1 } // #212
const copy213 = char_b ^ u16_a // #213
const size213 = (int(char_b ^ u16_a) & 1023) + 1 // #213
const stored213 = (int(copy213) & 1023) + 1 // #213
fn value_213() int { return (int(char_b ^ u16_a) & 1023) + 1 } // #213
fn from_copy_213() int { return (int(copy213) & 1023) + 1 } // #213
const copy214 = char_a ^ i32_b // #214
const size214 = (int(char_a ^ i32_b) & 1023) + 1 // #214
const stored214 = (int(copy214) & 1023) + 1 // #214
fn value_214() int { return (int(char_a ^ i32_b) & 1023) + 1 } // #214
fn from_copy_214() int { return (int(copy214) & 1023) + 1 } // #214
const copy215 = char_b ^ i32_a // #215
const size215 = (int(char_b ^ i32_a) & 1023) + 1 // #215
const stored215 = (int(copy215) & 1023) + 1 // #215
fn value_215() int { return (int(char_b ^ i32_a) & 1023) + 1 } // #215
fn from_copy_215() int { return (int(copy215) & 1023) + 1 } // #215
const copy216 = char_a ^ u32_b // #216
const size216 = (int(char_a ^ u32_b) & 1023) + 1 // #216
const stored216 = (int(copy216) & 1023) + 1 // #216
fn value_216() int { return (int(char_a ^ u32_b) & 1023) + 1 } // #216
fn from_copy_216() int { return (int(copy216) & 1023) + 1 } // #216
const copy217 = char_b ^ u32_a // #217
const size217 = (int(char_b ^ u32_a) & 1023) + 1 // #217
const stored217 = (int(copy217) & 1023) + 1 // #217
fn value_217() int { return (int(char_b ^ u32_a) & 1023) + 1 } // #217
fn from_copy_217() int { return (int(copy217) & 1023) + 1 } // #217
const copy218 = char_a ^ i64_b // #218
const size218 = (int(char_a ^ i64_b) & 1023) + 1 // #218
const stored218 = (int(copy218) & 1023) + 1 // #218
fn value_218() int { return (int(char_a ^ i64_b) & 1023) + 1 } // #218
fn from_copy_218() int { return (int(copy218) & 1023) + 1 } // #218
const copy219 = char_b ^ i64_a // #219
const size219 = (int(char_b ^ i64_a) & 1023) + 1 // #219
const stored219 = (int(copy219) & 1023) + 1 // #219
fn value_219() int { return (int(char_b ^ i64_a) & 1023) + 1 } // #219
fn from_copy_219() int { return (int(copy219) & 1023) + 1 } // #219
const copy220 = char_a ^ u64_b // #220
const size220 = (int(char_a ^ u64_b) & 1023) + 1 // #220
const stored220 = (int(copy220) & 1023) + 1 // #220
fn value_220() int { return (int(char_a ^ u64_b) & 1023) + 1 } // #220
fn from_copy_220() int { return (int(copy220) & 1023) + 1 } // #220
const copy221 = char_b ^ u64_a // #221
const size221 = (int(char_b ^ u64_a) & 1023) + 1 // #221
const stored221 = (int(copy221) & 1023) + 1 // #221
fn value_221() int { return (int(char_b ^ u64_a) & 1023) + 1 } // #221
fn from_copy_221() int { return (int(copy221) & 1023) + 1 } // #221
const copy222 = char_a ^ int_b // #222
const size222 = (int(char_a ^ int_b) & 1023) + 1 // #222
const stored222 = (int(copy222) & 1023) + 1 // #222
fn value_222() int { return (int(char_a ^ int_b) & 1023) + 1 } // #222
fn from_copy_222() int { return (int(copy222) & 1023) + 1 } // #222
const copy223 = char_b ^ int_a // #223
const size223 = (int(char_b ^ int_a) & 1023) + 1 // #223
const stored223 = (int(copy223) & 1023) + 1 // #223
fn value_223() int { return (int(char_b ^ int_a) & 1023) + 1 } // #223
fn from_copy_223() int { return (int(copy223) & 1023) + 1 } // #223
const copy224 = char_a ^ lit_b // #224
const size224 = (int(char_a ^ lit_b) & 1023) + 1 // #224
const stored224 = (int(copy224) & 1023) + 1 // #224
fn value_224() int { return (int(char_a ^ lit_b) & 1023) + 1 } // #224
fn from_copy_224() int { return (int(copy224) & 1023) + 1 } // #224
const copy225 = char_b ^ lit_a // #225
const size225 = (int(char_b ^ lit_a) & 1023) + 1 // #225
const stored225 = (int(copy225) & 1023) + 1 // #225
fn value_225() int { return (int(char_b ^ lit_a) & 1023) + 1 } // #225
fn from_copy_225() int { return (int(copy225) & 1023) + 1 } // #225
const copy226 = char_a ^ sum_b // #226
const size226 = (int(char_a ^ sum_b) & 1023) + 1 // #226
const stored226 = (int(copy226) & 1023) + 1 // #226
fn value_226() int { return (int(char_a ^ sum_b) & 1023) + 1 } // #226
fn from_copy_226() int { return (int(copy226) & 1023) + 1 } // #226
const copy227 = char_b ^ sum_a // #227
const size227 = (int(char_b ^ sum_a) & 1023) + 1 // #227
const stored227 = (int(copy227) & 1023) + 1 // #227
fn value_227() int { return (int(char_b ^ sum_a) & 1023) + 1 } // #227
fn from_copy_227() int { return (int(copy227) & 1023) + 1 } // #227
const copy228 = char_a ^ rune_b // #228
const size228 = (int(char_a ^ rune_b) & 1023) + 1 // #228
const stored228 = (int(copy228) & 1023) + 1 // #228
fn value_228() int { return (int(char_a ^ rune_b) & 1023) + 1 } // #228
fn from_copy_228() int { return (int(copy228) & 1023) + 1 } // #228
const copy229 = char_b ^ rune_a // #229
const size229 = (int(char_b ^ rune_a) & 1023) + 1 // #229
const stored229 = (int(copy229) & 1023) + 1 // #229
fn value_229() int { return (int(char_b ^ rune_a) & 1023) + 1 } // #229
fn from_copy_229() int { return (int(copy229) & 1023) + 1 } // #229
const copy230 = char_a ^ usize_b // #230
const size230 = (int(char_a ^ usize_b) & 1023) + 1 // #230
const stored230 = (int(copy230) & 1023) + 1 // #230
fn value_230() int { return (int(char_a ^ usize_b) & 1023) + 1 } // #230
fn from_copy_230() int { return (int(copy230) & 1023) + 1 } // #230
const copy231 = char_b ^ usize_a // #231
const size231 = (int(char_b ^ usize_a) & 1023) + 1 // #231
const stored231 = (int(copy231) & 1023) + 1 // #231
fn value_231() int { return (int(char_b ^ usize_a) & 1023) + 1 } // #231
fn from_copy_231() int { return (int(copy231) & 1023) + 1 } // #231
const copy232 = char_a ^ isize_b // #232
const size232 = (int(char_a ^ isize_b) & 1023) + 1 // #232
const stored232 = (int(copy232) & 1023) + 1 // #232
fn value_232() int { return (int(char_a ^ isize_b) & 1023) + 1 } // #232
fn from_copy_232() int { return (int(copy232) & 1023) + 1 } // #232
const copy233 = char_b ^ isize_a // #233
const size233 = (int(char_b ^ isize_a) & 1023) + 1 // #233
const stored233 = (int(copy233) & 1023) + 1 // #233
fn value_233() int { return (int(char_b ^ isize_a) & 1023) + 1 } // #233
fn from_copy_233() int { return (int(copy233) & 1023) + 1 } // #233
const copy234 = char_a ^ char_b // #234
const size234 = (int(char_a ^ char_b) & 1023) + 1 // #234
const stored234 = (int(copy234) & 1023) + 1 // #234
fn value_234() int { return (int(char_a ^ char_b) & 1023) + 1 } // #234
fn from_copy_234() int { return (int(copy234) & 1023) + 1 } // #234
const copy235 = char_b ^ char_a // #235
const size235 = (int(char_b ^ char_a) & 1023) + 1 // #235
const stored235 = (int(copy235) & 1023) + 1 // #235
fn value_235() int { return (int(char_b ^ char_a) & 1023) + 1 } // #235
fn from_copy_235() int { return (int(copy235) & 1023) + 1 } // #235
const copy236 = char_a ^ size_b // #236
const size236 = (int(char_a ^ size_b) & 1023) + 1 // #236
const stored236 = (int(copy236) & 1023) + 1 // #236
fn value_236() int { return (int(char_a ^ size_b) & 1023) + 1 } // #236
fn from_copy_236() int { return (int(copy236) & 1023) + 1 } // #236
const copy237 = char_b ^ size_a // #237
const size237 = (int(char_b ^ size_a) & 1023) + 1 // #237
const stored237 = (int(copy237) & 1023) + 1 // #237
fn value_237() int { return (int(char_b ^ size_a) & 1023) + 1 } // #237
fn from_copy_237() int { return (int(copy237) & 1023) + 1 } // #237
const copy238 = size_a ^ i8_b // #238
const size238 = (int(size_a ^ i8_b) & 1023) + 1 // #238
const stored238 = (int(copy238) & 1023) + 1 // #238
fn value_238() int { return (int(size_a ^ i8_b) & 1023) + 1 } // #238
fn from_copy_238() int { return (int(copy238) & 1023) + 1 } // #238
const copy239 = size_b ^ i8_a // #239
const size239 = (int(size_b ^ i8_a) & 1023) + 1 // #239
const stored239 = (int(copy239) & 1023) + 1 // #239
fn value_239() int { return (int(size_b ^ i8_a) & 1023) + 1 } // #239
fn from_copy_239() int { return (int(copy239) & 1023) + 1 } // #239
const copy240 = size_a ^ u8_b // #240
const size240 = (int(size_a ^ u8_b) & 1023) + 1 // #240
const stored240 = (int(copy240) & 1023) + 1 // #240
fn value_240() int { return (int(size_a ^ u8_b) & 1023) + 1 } // #240
fn from_copy_240() int { return (int(copy240) & 1023) + 1 } // #240
const copy241 = size_b ^ u8_a // #241
const size241 = (int(size_b ^ u8_a) & 1023) + 1 // #241
const stored241 = (int(copy241) & 1023) + 1 // #241
fn value_241() int { return (int(size_b ^ u8_a) & 1023) + 1 } // #241
fn from_copy_241() int { return (int(copy241) & 1023) + 1 } // #241
const copy242 = size_a ^ i16_b // #242
const size242 = (int(size_a ^ i16_b) & 1023) + 1 // #242
const stored242 = (int(copy242) & 1023) + 1 // #242
fn value_242() int { return (int(size_a ^ i16_b) & 1023) + 1 } // #242
fn from_copy_242() int { return (int(copy242) & 1023) + 1 } // #242
const copy243 = size_b ^ i16_a // #243
const size243 = (int(size_b ^ i16_a) & 1023) + 1 // #243
const stored243 = (int(copy243) & 1023) + 1 // #243
fn value_243() int { return (int(size_b ^ i16_a) & 1023) + 1 } // #243
fn from_copy_243() int { return (int(copy243) & 1023) + 1 } // #243
const copy244 = size_a ^ u16_b // #244
const size244 = (int(size_a ^ u16_b) & 1023) + 1 // #244
const stored244 = (int(copy244) & 1023) + 1 // #244
fn value_244() int { return (int(size_a ^ u16_b) & 1023) + 1 } // #244
fn from_copy_244() int { return (int(copy244) & 1023) + 1 } // #244
const copy245 = size_b ^ u16_a // #245
const size245 = (int(size_b ^ u16_a) & 1023) + 1 // #245
const stored245 = (int(copy245) & 1023) + 1 // #245
fn value_245() int { return (int(size_b ^ u16_a) & 1023) + 1 } // #245
fn from_copy_245() int { return (int(copy245) & 1023) + 1 } // #245
const copy246 = size_a ^ i32_b // #246
const size246 = (int(size_a ^ i32_b) & 1023) + 1 // #246
const stored246 = (int(copy246) & 1023) + 1 // #246
fn value_246() int { return (int(size_a ^ i32_b) & 1023) + 1 } // #246
fn from_copy_246() int { return (int(copy246) & 1023) + 1 } // #246
const copy247 = size_b ^ i32_a // #247
const size247 = (int(size_b ^ i32_a) & 1023) + 1 // #247
const stored247 = (int(copy247) & 1023) + 1 // #247
fn value_247() int { return (int(size_b ^ i32_a) & 1023) + 1 } // #247
fn from_copy_247() int { return (int(copy247) & 1023) + 1 } // #247
const copy248 = size_a ^ u32_b // #248
const size248 = (int(size_a ^ u32_b) & 1023) + 1 // #248
const stored248 = (int(copy248) & 1023) + 1 // #248
fn value_248() int { return (int(size_a ^ u32_b) & 1023) + 1 } // #248
fn from_copy_248() int { return (int(copy248) & 1023) + 1 } // #248
const copy249 = size_b ^ u32_a // #249
const size249 = (int(size_b ^ u32_a) & 1023) + 1 // #249
const stored249 = (int(copy249) & 1023) + 1 // #249
fn value_249() int { return (int(size_b ^ u32_a) & 1023) + 1 } // #249
fn from_copy_249() int { return (int(copy249) & 1023) + 1 } // #249
const copy250 = size_a ^ i64_b // #250
const size250 = (int(size_a ^ i64_b) & 1023) + 1 // #250
const stored250 = (int(copy250) & 1023) + 1 // #250
fn value_250() int { return (int(size_a ^ i64_b) & 1023) + 1 } // #250
fn from_copy_250() int { return (int(copy250) & 1023) + 1 } // #250
const copy251 = size_b ^ i64_a // #251
const size251 = (int(size_b ^ i64_a) & 1023) + 1 // #251
const stored251 = (int(copy251) & 1023) + 1 // #251
fn value_251() int { return (int(size_b ^ i64_a) & 1023) + 1 } // #251
fn from_copy_251() int { return (int(copy251) & 1023) + 1 } // #251
const copy252 = size_a ^ u64_b // #252
const size252 = (int(size_a ^ u64_b) & 1023) + 1 // #252
const stored252 = (int(copy252) & 1023) + 1 // #252
fn value_252() int { return (int(size_a ^ u64_b) & 1023) + 1 } // #252
fn from_copy_252() int { return (int(copy252) & 1023) + 1 } // #252
const copy253 = size_b ^ u64_a // #253
const size253 = (int(size_b ^ u64_a) & 1023) + 1 // #253
const stored253 = (int(copy253) & 1023) + 1 // #253
fn value_253() int { return (int(size_b ^ u64_a) & 1023) + 1 } // #253
fn from_copy_253() int { return (int(copy253) & 1023) + 1 } // #253
const copy254 = size_a ^ int_b // #254
const size254 = (int(size_a ^ int_b) & 1023) + 1 // #254
const stored254 = (int(copy254) & 1023) + 1 // #254
fn value_254() int { return (int(size_a ^ int_b) & 1023) + 1 } // #254
fn from_copy_254() int { return (int(copy254) & 1023) + 1 } // #254
const copy255 = size_b ^ int_a // #255
const size255 = (int(size_b ^ int_a) & 1023) + 1 // #255
const stored255 = (int(copy255) & 1023) + 1 // #255
fn value_255() int { return (int(size_b ^ int_a) & 1023) + 1 } // #255
fn from_copy_255() int { return (int(copy255) & 1023) + 1 } // #255
const copy256 = size_a ^ lit_b // #256
const size256 = (int(size_a ^ lit_b) & 1023) + 1 // #256
const stored256 = (int(copy256) & 1023) + 1 // #256
fn value_256() int { return (int(size_a ^ lit_b) & 1023) + 1 } // #256
fn from_copy_256() int { return (int(copy256) & 1023) + 1 } // #256
const copy257 = size_b ^ lit_a // #257
const size257 = (int(size_b ^ lit_a) & 1023) + 1 // #257
const stored257 = (int(copy257) & 1023) + 1 // #257
fn value_257() int { return (int(size_b ^ lit_a) & 1023) + 1 } // #257
fn from_copy_257() int { return (int(copy257) & 1023) + 1 } // #257
const copy258 = size_a ^ sum_b // #258
const size258 = (int(size_a ^ sum_b) & 1023) + 1 // #258
const stored258 = (int(copy258) & 1023) + 1 // #258
fn value_258() int { return (int(size_a ^ sum_b) & 1023) + 1 } // #258
fn from_copy_258() int { return (int(copy258) & 1023) + 1 } // #258
const copy259 = size_b ^ sum_a // #259
const size259 = (int(size_b ^ sum_a) & 1023) + 1 // #259
const stored259 = (int(copy259) & 1023) + 1 // #259
fn value_259() int { return (int(size_b ^ sum_a) & 1023) + 1 } // #259
fn from_copy_259() int { return (int(copy259) & 1023) + 1 } // #259
const copy260 = size_a ^ rune_b // #260
const size260 = (int(size_a ^ rune_b) & 1023) + 1 // #260
const stored260 = (int(copy260) & 1023) + 1 // #260
fn value_260() int { return (int(size_a ^ rune_b) & 1023) + 1 } // #260
fn from_copy_260() int { return (int(copy260) & 1023) + 1 } // #260
const copy261 = size_b ^ rune_a // #261
const size261 = (int(size_b ^ rune_a) & 1023) + 1 // #261
const stored261 = (int(copy261) & 1023) + 1 // #261
fn value_261() int { return (int(size_b ^ rune_a) & 1023) + 1 } // #261
fn from_copy_261() int { return (int(copy261) & 1023) + 1 } // #261
const copy262 = size_a ^ usize_b // #262
const size262 = (int(size_a ^ usize_b) & 1023) + 1 // #262
const stored262 = (int(copy262) & 1023) + 1 // #262
fn value_262() int { return (int(size_a ^ usize_b) & 1023) + 1 } // #262
fn from_copy_262() int { return (int(copy262) & 1023) + 1 } // #262
const copy263 = size_b ^ usize_a // #263
const size263 = (int(size_b ^ usize_a) & 1023) + 1 // #263
const stored263 = (int(copy263) & 1023) + 1 // #263
fn value_263() int { return (int(size_b ^ usize_a) & 1023) + 1 } // #263
fn from_copy_263() int { return (int(copy263) & 1023) + 1 } // #263
const copy264 = size_a ^ isize_b // #264
const size264 = (int(size_a ^ isize_b) & 1023) + 1 // #264
const stored264 = (int(copy264) & 1023) + 1 // #264
fn value_264() int { return (int(size_a ^ isize_b) & 1023) + 1 } // #264
fn from_copy_264() int { return (int(copy264) & 1023) + 1 } // #264
const copy265 = size_b ^ isize_a // #265
const size265 = (int(size_b ^ isize_a) & 1023) + 1 // #265
const stored265 = (int(copy265) & 1023) + 1 // #265
fn value_265() int { return (int(size_b ^ isize_a) & 1023) + 1 } // #265
fn from_copy_265() int { return (int(copy265) & 1023) + 1 } // #265
const copy266 = size_a ^ char_b // #266
const size266 = (int(size_a ^ char_b) & 1023) + 1 // #266
const stored266 = (int(copy266) & 1023) + 1 // #266
fn value_266() int { return (int(size_a ^ char_b) & 1023) + 1 } // #266
fn from_copy_266() int { return (int(copy266) & 1023) + 1 } // #266
const copy267 = size_b ^ char_a // #267
const size267 = (int(size_b ^ char_a) & 1023) + 1 // #267
const stored267 = (int(copy267) & 1023) + 1 // #267
fn value_267() int { return (int(size_b ^ char_a) & 1023) + 1 } // #267
fn from_copy_267() int { return (int(copy267) & 1023) + 1 } // #267
const copy268 = size_a ^ size_b // #268
const size268 = (int(size_a ^ size_b) & 1023) + 1 // #268
const stored268 = (int(copy268) & 1023) + 1 // #268
fn value_268() int { return (int(size_a ^ size_b) & 1023) + 1 } // #268
fn from_copy_268() int { return (int(copy268) & 1023) + 1 } // #268
const copy269 = size_b ^ size_a // #269
const size269 = (int(size_b ^ size_a) & 1023) + 1 // #269
const stored269 = (int(copy269) & 1023) + 1 // #269
fn value_269() int { return (int(size_b ^ size_a) & 1023) + 1 } // #269
fn from_copy_269() int { return (int(copy269) & 1023) + 1 } // #269

fn part0(mut c Counter) {
	c.check('i8_a ^ rune_b', size0, [size0]u8{}.len, [(int(i8_a ^ rune_b) & 1023) + 1]u8{}.len, stored0, [stored0]u8{}.len) // #0
	c.compare('i8_a ^ rune_b', size0, value_0()) // #0
	c.compare('stored i8_a ^ rune_b', stored0, from_copy_0()) // #0
	c.check('i8_b ^ rune_a', size1, [size1]u8{}.len, [(int(i8_b ^ rune_a) & 1023) + 1]u8{}.len, stored1, [stored1]u8{}.len) // #1
	c.compare('i8_b ^ rune_a', size1, value_1()) // #1
	c.compare('stored i8_b ^ rune_a', stored1, from_copy_1()) // #1
	c.check('i8_a ^ usize_b', size2, [size2]u8{}.len, [(int(i8_a ^ usize_b) & 1023) + 1]u8{}.len, stored2, [stored2]u8{}.len) // #2
	c.compare('i8_a ^ usize_b', size2, value_2()) // #2
	c.compare('stored i8_a ^ usize_b', stored2, from_copy_2()) // #2
	c.check('i8_b ^ usize_a', size3, [size3]u8{}.len, [(int(i8_b ^ usize_a) & 1023) + 1]u8{}.len, stored3, [stored3]u8{}.len) // #3
	c.compare('i8_b ^ usize_a', size3, value_3()) // #3
	c.compare('stored i8_b ^ usize_a', stored3, from_copy_3()) // #3
	c.check('i8_a ^ isize_b', size4, [size4]u8{}.len, [(int(i8_a ^ isize_b) & 1023) + 1]u8{}.len, stored4, [stored4]u8{}.len) // #4
	c.compare('i8_a ^ isize_b', size4, value_4()) // #4
	c.compare('stored i8_a ^ isize_b', stored4, from_copy_4()) // #4
	c.check('i8_b ^ isize_a', size5, [size5]u8{}.len, [(int(i8_b ^ isize_a) & 1023) + 1]u8{}.len, stored5, [stored5]u8{}.len) // #5
	c.compare('i8_b ^ isize_a', size5, value_5()) // #5
	c.compare('stored i8_b ^ isize_a', stored5, from_copy_5()) // #5
	c.check('i8_a ^ char_b', size6, [size6]u8{}.len, [(int(i8_a ^ char_b) & 1023) + 1]u8{}.len, stored6, [stored6]u8{}.len) // #6
	c.compare('i8_a ^ char_b', size6, value_6()) // #6
	c.compare('stored i8_a ^ char_b', stored6, from_copy_6()) // #6
	c.check('i8_b ^ char_a', size7, [size7]u8{}.len, [(int(i8_b ^ char_a) & 1023) + 1]u8{}.len, stored7, [stored7]u8{}.len) // #7
	c.compare('i8_b ^ char_a', size7, value_7()) // #7
	c.compare('stored i8_b ^ char_a', stored7, from_copy_7()) // #7
	c.check('i8_a ^ size_b', size8, [size8]u8{}.len, [(int(i8_a ^ size_b) & 1023) + 1]u8{}.len, stored8, [stored8]u8{}.len) // #8
	c.compare('i8_a ^ size_b', size8, value_8()) // #8
	c.compare('stored i8_a ^ size_b', stored8, from_copy_8()) // #8
	c.check('i8_b ^ size_a', size9, [size9]u8{}.len, [(int(i8_b ^ size_a) & 1023) + 1]u8{}.len, stored9, [stored9]u8{}.len) // #9
	c.compare('i8_b ^ size_a', size9, value_9()) // #9
	c.compare('stored i8_b ^ size_a', stored9, from_copy_9()) // #9
	c.check('u8_a ^ rune_b', size10, [size10]u8{}.len, [(int(u8_a ^ rune_b) & 1023) + 1]u8{}.len, stored10, [stored10]u8{}.len) // #10
	c.compare('u8_a ^ rune_b', size10, value_10()) // #10
	c.compare('stored u8_a ^ rune_b', stored10, from_copy_10()) // #10
	c.check('u8_b ^ rune_a', size11, [size11]u8{}.len, [(int(u8_b ^ rune_a) & 1023) + 1]u8{}.len, stored11, [stored11]u8{}.len) // #11
	c.compare('u8_b ^ rune_a', size11, value_11()) // #11
	c.compare('stored u8_b ^ rune_a', stored11, from_copy_11()) // #11
	c.check('u8_a ^ usize_b', size12, [size12]u8{}.len, [(int(u8_a ^ usize_b) & 1023) + 1]u8{}.len, stored12, [stored12]u8{}.len) // #12
	c.compare('u8_a ^ usize_b', size12, value_12()) // #12
	c.compare('stored u8_a ^ usize_b', stored12, from_copy_12()) // #12
	c.check('u8_b ^ usize_a', size13, [size13]u8{}.len, [(int(u8_b ^ usize_a) & 1023) + 1]u8{}.len, stored13, [stored13]u8{}.len) // #13
	c.compare('u8_b ^ usize_a', size13, value_13()) // #13
	c.compare('stored u8_b ^ usize_a', stored13, from_copy_13()) // #13
	c.check('u8_a ^ isize_b', size14, [size14]u8{}.len, [(int(u8_a ^ isize_b) & 1023) + 1]u8{}.len, stored14, [stored14]u8{}.len) // #14
	c.compare('u8_a ^ isize_b', size14, value_14()) // #14
	c.compare('stored u8_a ^ isize_b', stored14, from_copy_14()) // #14
	c.check('u8_b ^ isize_a', size15, [size15]u8{}.len, [(int(u8_b ^ isize_a) & 1023) + 1]u8{}.len, stored15, [stored15]u8{}.len) // #15
	c.compare('u8_b ^ isize_a', size15, value_15()) // #15
	c.compare('stored u8_b ^ isize_a', stored15, from_copy_15()) // #15
	c.check('u8_a ^ char_b', size16, [size16]u8{}.len, [(int(u8_a ^ char_b) & 1023) + 1]u8{}.len, stored16, [stored16]u8{}.len) // #16
	c.compare('u8_a ^ char_b', size16, value_16()) // #16
	c.compare('stored u8_a ^ char_b', stored16, from_copy_16()) // #16
	c.check('u8_b ^ char_a', size17, [size17]u8{}.len, [(int(u8_b ^ char_a) & 1023) + 1]u8{}.len, stored17, [stored17]u8{}.len) // #17
	c.compare('u8_b ^ char_a', size17, value_17()) // #17
	c.compare('stored u8_b ^ char_a', stored17, from_copy_17()) // #17
	c.check('u8_a ^ size_b', size18, [size18]u8{}.len, [(int(u8_a ^ size_b) & 1023) + 1]u8{}.len, stored18, [stored18]u8{}.len) // #18
	c.compare('u8_a ^ size_b', size18, value_18()) // #18
	c.compare('stored u8_a ^ size_b', stored18, from_copy_18()) // #18
	c.check('u8_b ^ size_a', size19, [size19]u8{}.len, [(int(u8_b ^ size_a) & 1023) + 1]u8{}.len, stored19, [stored19]u8{}.len) // #19
	c.compare('u8_b ^ size_a', size19, value_19()) // #19
	c.compare('stored u8_b ^ size_a', stored19, from_copy_19()) // #19
	c.check('i16_a ^ rune_b', size20, [size20]u8{}.len, [(int(i16_a ^ rune_b) & 1023) + 1]u8{}.len, stored20, [stored20]u8{}.len) // #20
	c.compare('i16_a ^ rune_b', size20, value_20()) // #20
	c.compare('stored i16_a ^ rune_b', stored20, from_copy_20()) // #20
	c.check('i16_b ^ rune_a', size21, [size21]u8{}.len, [(int(i16_b ^ rune_a) & 1023) + 1]u8{}.len, stored21, [stored21]u8{}.len) // #21
	c.compare('i16_b ^ rune_a', size21, value_21()) // #21
	c.compare('stored i16_b ^ rune_a', stored21, from_copy_21()) // #21
	c.check('i16_a ^ usize_b', size22, [size22]u8{}.len, [(int(i16_a ^ usize_b) & 1023) + 1]u8{}.len, stored22, [stored22]u8{}.len) // #22
	c.compare('i16_a ^ usize_b', size22, value_22()) // #22
	c.compare('stored i16_a ^ usize_b', stored22, from_copy_22()) // #22
	c.check('i16_b ^ usize_a', size23, [size23]u8{}.len, [(int(i16_b ^ usize_a) & 1023) + 1]u8{}.len, stored23, [stored23]u8{}.len) // #23
	c.compare('i16_b ^ usize_a', size23, value_23()) // #23
	c.compare('stored i16_b ^ usize_a', stored23, from_copy_23()) // #23
	c.check('i16_a ^ isize_b', size24, [size24]u8{}.len, [(int(i16_a ^ isize_b) & 1023) + 1]u8{}.len, stored24, [stored24]u8{}.len) // #24
	c.compare('i16_a ^ isize_b', size24, value_24()) // #24
	c.compare('stored i16_a ^ isize_b', stored24, from_copy_24()) // #24
	c.check('i16_b ^ isize_a', size25, [size25]u8{}.len, [(int(i16_b ^ isize_a) & 1023) + 1]u8{}.len, stored25, [stored25]u8{}.len) // #25
	c.compare('i16_b ^ isize_a', size25, value_25()) // #25
	c.compare('stored i16_b ^ isize_a', stored25, from_copy_25()) // #25
	c.check('i16_a ^ char_b', size26, [size26]u8{}.len, [(int(i16_a ^ char_b) & 1023) + 1]u8{}.len, stored26, [stored26]u8{}.len) // #26
	c.compare('i16_a ^ char_b', size26, value_26()) // #26
	c.compare('stored i16_a ^ char_b', stored26, from_copy_26()) // #26
	c.check('i16_b ^ char_a', size27, [size27]u8{}.len, [(int(i16_b ^ char_a) & 1023) + 1]u8{}.len, stored27, [stored27]u8{}.len) // #27
	c.compare('i16_b ^ char_a', size27, value_27()) // #27
	c.compare('stored i16_b ^ char_a', stored27, from_copy_27()) // #27
	c.check('i16_a ^ size_b', size28, [size28]u8{}.len, [(int(i16_a ^ size_b) & 1023) + 1]u8{}.len, stored28, [stored28]u8{}.len) // #28
	c.compare('i16_a ^ size_b', size28, value_28()) // #28
	c.compare('stored i16_a ^ size_b', stored28, from_copy_28()) // #28
	c.check('i16_b ^ size_a', size29, [size29]u8{}.len, [(int(i16_b ^ size_a) & 1023) + 1]u8{}.len, stored29, [stored29]u8{}.len) // #29
	c.compare('i16_b ^ size_a', size29, value_29()) // #29
	c.compare('stored i16_b ^ size_a', stored29, from_copy_29()) // #29
}

fn part1(mut c Counter) {
	c.check('u16_a ^ rune_b', size30, [size30]u8{}.len, [(int(u16_a ^ rune_b) & 1023) + 1]u8{}.len, stored30, [stored30]u8{}.len) // #30
	c.compare('u16_a ^ rune_b', size30, value_30()) // #30
	c.compare('stored u16_a ^ rune_b', stored30, from_copy_30()) // #30
	c.check('u16_b ^ rune_a', size31, [size31]u8{}.len, [(int(u16_b ^ rune_a) & 1023) + 1]u8{}.len, stored31, [stored31]u8{}.len) // #31
	c.compare('u16_b ^ rune_a', size31, value_31()) // #31
	c.compare('stored u16_b ^ rune_a', stored31, from_copy_31()) // #31
	c.check('u16_a ^ usize_b', size32, [size32]u8{}.len, [(int(u16_a ^ usize_b) & 1023) + 1]u8{}.len, stored32, [stored32]u8{}.len) // #32
	c.compare('u16_a ^ usize_b', size32, value_32()) // #32
	c.compare('stored u16_a ^ usize_b', stored32, from_copy_32()) // #32
	c.check('u16_b ^ usize_a', size33, [size33]u8{}.len, [(int(u16_b ^ usize_a) & 1023) + 1]u8{}.len, stored33, [stored33]u8{}.len) // #33
	c.compare('u16_b ^ usize_a', size33, value_33()) // #33
	c.compare('stored u16_b ^ usize_a', stored33, from_copy_33()) // #33
	c.check('u16_a ^ isize_b', size34, [size34]u8{}.len, [(int(u16_a ^ isize_b) & 1023) + 1]u8{}.len, stored34, [stored34]u8{}.len) // #34
	c.compare('u16_a ^ isize_b', size34, value_34()) // #34
	c.compare('stored u16_a ^ isize_b', stored34, from_copy_34()) // #34
	c.check('u16_b ^ isize_a', size35, [size35]u8{}.len, [(int(u16_b ^ isize_a) & 1023) + 1]u8{}.len, stored35, [stored35]u8{}.len) // #35
	c.compare('u16_b ^ isize_a', size35, value_35()) // #35
	c.compare('stored u16_b ^ isize_a', stored35, from_copy_35()) // #35
	c.check('u16_a ^ char_b', size36, [size36]u8{}.len, [(int(u16_a ^ char_b) & 1023) + 1]u8{}.len, stored36, [stored36]u8{}.len) // #36
	c.compare('u16_a ^ char_b', size36, value_36()) // #36
	c.compare('stored u16_a ^ char_b', stored36, from_copy_36()) // #36
	c.check('u16_b ^ char_a', size37, [size37]u8{}.len, [(int(u16_b ^ char_a) & 1023) + 1]u8{}.len, stored37, [stored37]u8{}.len) // #37
	c.compare('u16_b ^ char_a', size37, value_37()) // #37
	c.compare('stored u16_b ^ char_a', stored37, from_copy_37()) // #37
	c.check('u16_a ^ size_b', size38, [size38]u8{}.len, [(int(u16_a ^ size_b) & 1023) + 1]u8{}.len, stored38, [stored38]u8{}.len) // #38
	c.compare('u16_a ^ size_b', size38, value_38()) // #38
	c.compare('stored u16_a ^ size_b', stored38, from_copy_38()) // #38
	c.check('u16_b ^ size_a', size39, [size39]u8{}.len, [(int(u16_b ^ size_a) & 1023) + 1]u8{}.len, stored39, [stored39]u8{}.len) // #39
	c.compare('u16_b ^ size_a', size39, value_39()) // #39
	c.compare('stored u16_b ^ size_a', stored39, from_copy_39()) // #39
	c.check('i32_a ^ rune_b', size40, [size40]u8{}.len, [(int(i32_a ^ rune_b) & 1023) + 1]u8{}.len, stored40, [stored40]u8{}.len) // #40
	c.compare('i32_a ^ rune_b', size40, value_40()) // #40
	c.compare('stored i32_a ^ rune_b', stored40, from_copy_40()) // #40
	c.check('i32_b ^ rune_a', size41, [size41]u8{}.len, [(int(i32_b ^ rune_a) & 1023) + 1]u8{}.len, stored41, [stored41]u8{}.len) // #41
	c.compare('i32_b ^ rune_a', size41, value_41()) // #41
	c.compare('stored i32_b ^ rune_a', stored41, from_copy_41()) // #41
	c.check('i32_a ^ usize_b', size42, [size42]u8{}.len, [(int(i32_a ^ usize_b) & 1023) + 1]u8{}.len, stored42, [stored42]u8{}.len) // #42
	c.compare('i32_a ^ usize_b', size42, value_42()) // #42
	c.compare('stored i32_a ^ usize_b', stored42, from_copy_42()) // #42
	c.check('i32_b ^ usize_a', size43, [size43]u8{}.len, [(int(i32_b ^ usize_a) & 1023) + 1]u8{}.len, stored43, [stored43]u8{}.len) // #43
	c.compare('i32_b ^ usize_a', size43, value_43()) // #43
	c.compare('stored i32_b ^ usize_a', stored43, from_copy_43()) // #43
	c.check('i32_a ^ isize_b', size44, [size44]u8{}.len, [(int(i32_a ^ isize_b) & 1023) + 1]u8{}.len, stored44, [stored44]u8{}.len) // #44
	c.compare('i32_a ^ isize_b', size44, value_44()) // #44
	c.compare('stored i32_a ^ isize_b', stored44, from_copy_44()) // #44
	c.check('i32_b ^ isize_a', size45, [size45]u8{}.len, [(int(i32_b ^ isize_a) & 1023) + 1]u8{}.len, stored45, [stored45]u8{}.len) // #45
	c.compare('i32_b ^ isize_a', size45, value_45()) // #45
	c.compare('stored i32_b ^ isize_a', stored45, from_copy_45()) // #45
	c.check('i32_a ^ char_b', size46, [size46]u8{}.len, [(int(i32_a ^ char_b) & 1023) + 1]u8{}.len, stored46, [stored46]u8{}.len) // #46
	c.compare('i32_a ^ char_b', size46, value_46()) // #46
	c.compare('stored i32_a ^ char_b', stored46, from_copy_46()) // #46
	c.check('i32_b ^ char_a', size47, [size47]u8{}.len, [(int(i32_b ^ char_a) & 1023) + 1]u8{}.len, stored47, [stored47]u8{}.len) // #47
	c.compare('i32_b ^ char_a', size47, value_47()) // #47
	c.compare('stored i32_b ^ char_a', stored47, from_copy_47()) // #47
	c.check('i32_a ^ size_b', size48, [size48]u8{}.len, [(int(i32_a ^ size_b) & 1023) + 1]u8{}.len, stored48, [stored48]u8{}.len) // #48
	c.compare('i32_a ^ size_b', size48, value_48()) // #48
	c.compare('stored i32_a ^ size_b', stored48, from_copy_48()) // #48
	c.check('i32_b ^ size_a', size49, [size49]u8{}.len, [(int(i32_b ^ size_a) & 1023) + 1]u8{}.len, stored49, [stored49]u8{}.len) // #49
	c.compare('i32_b ^ size_a', size49, value_49()) // #49
	c.compare('stored i32_b ^ size_a', stored49, from_copy_49()) // #49
	c.check('u32_a ^ rune_b', size50, [size50]u8{}.len, [(int(u32_a ^ rune_b) & 1023) + 1]u8{}.len, stored50, [stored50]u8{}.len) // #50
	c.compare('u32_a ^ rune_b', size50, value_50()) // #50
	c.compare('stored u32_a ^ rune_b', stored50, from_copy_50()) // #50
	c.check('u32_b ^ rune_a', size51, [size51]u8{}.len, [(int(u32_b ^ rune_a) & 1023) + 1]u8{}.len, stored51, [stored51]u8{}.len) // #51
	c.compare('u32_b ^ rune_a', size51, value_51()) // #51
	c.compare('stored u32_b ^ rune_a', stored51, from_copy_51()) // #51
	c.check('u32_a ^ usize_b', size52, [size52]u8{}.len, [(int(u32_a ^ usize_b) & 1023) + 1]u8{}.len, stored52, [stored52]u8{}.len) // #52
	c.compare('u32_a ^ usize_b', size52, value_52()) // #52
	c.compare('stored u32_a ^ usize_b', stored52, from_copy_52()) // #52
	c.check('u32_b ^ usize_a', size53, [size53]u8{}.len, [(int(u32_b ^ usize_a) & 1023) + 1]u8{}.len, stored53, [stored53]u8{}.len) // #53
	c.compare('u32_b ^ usize_a', size53, value_53()) // #53
	c.compare('stored u32_b ^ usize_a', stored53, from_copy_53()) // #53
	c.check('u32_a ^ isize_b', size54, [size54]u8{}.len, [(int(u32_a ^ isize_b) & 1023) + 1]u8{}.len, stored54, [stored54]u8{}.len) // #54
	c.compare('u32_a ^ isize_b', size54, value_54()) // #54
	c.compare('stored u32_a ^ isize_b', stored54, from_copy_54()) // #54
	c.check('u32_b ^ isize_a', size55, [size55]u8{}.len, [(int(u32_b ^ isize_a) & 1023) + 1]u8{}.len, stored55, [stored55]u8{}.len) // #55
	c.compare('u32_b ^ isize_a', size55, value_55()) // #55
	c.compare('stored u32_b ^ isize_a', stored55, from_copy_55()) // #55
	c.check('u32_a ^ char_b', size56, [size56]u8{}.len, [(int(u32_a ^ char_b) & 1023) + 1]u8{}.len, stored56, [stored56]u8{}.len) // #56
	c.compare('u32_a ^ char_b', size56, value_56()) // #56
	c.compare('stored u32_a ^ char_b', stored56, from_copy_56()) // #56
	c.check('u32_b ^ char_a', size57, [size57]u8{}.len, [(int(u32_b ^ char_a) & 1023) + 1]u8{}.len, stored57, [stored57]u8{}.len) // #57
	c.compare('u32_b ^ char_a', size57, value_57()) // #57
	c.compare('stored u32_b ^ char_a', stored57, from_copy_57()) // #57
	c.check('u32_a ^ size_b', size58, [size58]u8{}.len, [(int(u32_a ^ size_b) & 1023) + 1]u8{}.len, stored58, [stored58]u8{}.len) // #58
	c.compare('u32_a ^ size_b', size58, value_58()) // #58
	c.compare('stored u32_a ^ size_b', stored58, from_copy_58()) // #58
	c.check('u32_b ^ size_a', size59, [size59]u8{}.len, [(int(u32_b ^ size_a) & 1023) + 1]u8{}.len, stored59, [stored59]u8{}.len) // #59
	c.compare('u32_b ^ size_a', size59, value_59()) // #59
	c.compare('stored u32_b ^ size_a', stored59, from_copy_59()) // #59
}

fn part2(mut c Counter) {
	c.check('i64_a ^ rune_b', size60, [size60]u8{}.len, [(int(i64_a ^ rune_b) & 1023) + 1]u8{}.len, stored60, [stored60]u8{}.len) // #60
	c.compare('i64_a ^ rune_b', size60, value_60()) // #60
	c.compare('stored i64_a ^ rune_b', stored60, from_copy_60()) // #60
	c.check('i64_b ^ rune_a', size61, [size61]u8{}.len, [(int(i64_b ^ rune_a) & 1023) + 1]u8{}.len, stored61, [stored61]u8{}.len) // #61
	c.compare('i64_b ^ rune_a', size61, value_61()) // #61
	c.compare('stored i64_b ^ rune_a', stored61, from_copy_61()) // #61
	c.check('i64_a ^ usize_b', size62, [size62]u8{}.len, [(int(i64_a ^ usize_b) & 1023) + 1]u8{}.len, stored62, [stored62]u8{}.len) // #62
	c.compare('i64_a ^ usize_b', size62, value_62()) // #62
	c.compare('stored i64_a ^ usize_b', stored62, from_copy_62()) // #62
	c.check('i64_b ^ usize_a', size63, [size63]u8{}.len, [(int(i64_b ^ usize_a) & 1023) + 1]u8{}.len, stored63, [stored63]u8{}.len) // #63
	c.compare('i64_b ^ usize_a', size63, value_63()) // #63
	c.compare('stored i64_b ^ usize_a', stored63, from_copy_63()) // #63
	c.check('i64_a ^ isize_b', size64, [size64]u8{}.len, [(int(i64_a ^ isize_b) & 1023) + 1]u8{}.len, stored64, [stored64]u8{}.len) // #64
	c.compare('i64_a ^ isize_b', size64, value_64()) // #64
	c.compare('stored i64_a ^ isize_b', stored64, from_copy_64()) // #64
	c.check('i64_b ^ isize_a', size65, [size65]u8{}.len, [(int(i64_b ^ isize_a) & 1023) + 1]u8{}.len, stored65, [stored65]u8{}.len) // #65
	c.compare('i64_b ^ isize_a', size65, value_65()) // #65
	c.compare('stored i64_b ^ isize_a', stored65, from_copy_65()) // #65
	c.check('i64_a ^ char_b', size66, [size66]u8{}.len, [(int(i64_a ^ char_b) & 1023) + 1]u8{}.len, stored66, [stored66]u8{}.len) // #66
	c.compare('i64_a ^ char_b', size66, value_66()) // #66
	c.compare('stored i64_a ^ char_b', stored66, from_copy_66()) // #66
	c.check('i64_b ^ char_a', size67, [size67]u8{}.len, [(int(i64_b ^ char_a) & 1023) + 1]u8{}.len, stored67, [stored67]u8{}.len) // #67
	c.compare('i64_b ^ char_a', size67, value_67()) // #67
	c.compare('stored i64_b ^ char_a', stored67, from_copy_67()) // #67
	c.check('i64_a ^ size_b', size68, [size68]u8{}.len, [(int(i64_a ^ size_b) & 1023) + 1]u8{}.len, stored68, [stored68]u8{}.len) // #68
	c.compare('i64_a ^ size_b', size68, value_68()) // #68
	c.compare('stored i64_a ^ size_b', stored68, from_copy_68()) // #68
	c.check('i64_b ^ size_a', size69, [size69]u8{}.len, [(int(i64_b ^ size_a) & 1023) + 1]u8{}.len, stored69, [stored69]u8{}.len) // #69
	c.compare('i64_b ^ size_a', size69, value_69()) // #69
	c.compare('stored i64_b ^ size_a', stored69, from_copy_69()) // #69
	c.check('u64_a ^ rune_b', size70, [size70]u8{}.len, [(int(u64_a ^ rune_b) & 1023) + 1]u8{}.len, stored70, [stored70]u8{}.len) // #70
	c.compare('u64_a ^ rune_b', size70, value_70()) // #70
	c.compare('stored u64_a ^ rune_b', stored70, from_copy_70()) // #70
	c.check('u64_b ^ rune_a', size71, [size71]u8{}.len, [(int(u64_b ^ rune_a) & 1023) + 1]u8{}.len, stored71, [stored71]u8{}.len) // #71
	c.compare('u64_b ^ rune_a', size71, value_71()) // #71
	c.compare('stored u64_b ^ rune_a', stored71, from_copy_71()) // #71
	c.check('u64_a ^ usize_b', size72, [size72]u8{}.len, [(int(u64_a ^ usize_b) & 1023) + 1]u8{}.len, stored72, [stored72]u8{}.len) // #72
	c.compare('u64_a ^ usize_b', size72, value_72()) // #72
	c.compare('stored u64_a ^ usize_b', stored72, from_copy_72()) // #72
	c.check('u64_b ^ usize_a', size73, [size73]u8{}.len, [(int(u64_b ^ usize_a) & 1023) + 1]u8{}.len, stored73, [stored73]u8{}.len) // #73
	c.compare('u64_b ^ usize_a', size73, value_73()) // #73
	c.compare('stored u64_b ^ usize_a', stored73, from_copy_73()) // #73
	c.check('u64_a ^ isize_b', size74, [size74]u8{}.len, [(int(u64_a ^ isize_b) & 1023) + 1]u8{}.len, stored74, [stored74]u8{}.len) // #74
	c.compare('u64_a ^ isize_b', size74, value_74()) // #74
	c.compare('stored u64_a ^ isize_b', stored74, from_copy_74()) // #74
	c.check('u64_b ^ isize_a', size75, [size75]u8{}.len, [(int(u64_b ^ isize_a) & 1023) + 1]u8{}.len, stored75, [stored75]u8{}.len) // #75
	c.compare('u64_b ^ isize_a', size75, value_75()) // #75
	c.compare('stored u64_b ^ isize_a', stored75, from_copy_75()) // #75
	c.check('u64_a ^ char_b', size76, [size76]u8{}.len, [(int(u64_a ^ char_b) & 1023) + 1]u8{}.len, stored76, [stored76]u8{}.len) // #76
	c.compare('u64_a ^ char_b', size76, value_76()) // #76
	c.compare('stored u64_a ^ char_b', stored76, from_copy_76()) // #76
	c.check('u64_b ^ char_a', size77, [size77]u8{}.len, [(int(u64_b ^ char_a) & 1023) + 1]u8{}.len, stored77, [stored77]u8{}.len) // #77
	c.compare('u64_b ^ char_a', size77, value_77()) // #77
	c.compare('stored u64_b ^ char_a', stored77, from_copy_77()) // #77
	c.check('u64_a ^ size_b', size78, [size78]u8{}.len, [(int(u64_a ^ size_b) & 1023) + 1]u8{}.len, stored78, [stored78]u8{}.len) // #78
	c.compare('u64_a ^ size_b', size78, value_78()) // #78
	c.compare('stored u64_a ^ size_b', stored78, from_copy_78()) // #78
	c.check('u64_b ^ size_a', size79, [size79]u8{}.len, [(int(u64_b ^ size_a) & 1023) + 1]u8{}.len, stored79, [stored79]u8{}.len) // #79
	c.compare('u64_b ^ size_a', size79, value_79()) // #79
	c.compare('stored u64_b ^ size_a', stored79, from_copy_79()) // #79
	c.check('int_a ^ rune_b', size80, [size80]u8{}.len, [(int(int_a ^ rune_b) & 1023) + 1]u8{}.len, stored80, [stored80]u8{}.len) // #80
	c.compare('int_a ^ rune_b', size80, value_80()) // #80
	c.compare('stored int_a ^ rune_b', stored80, from_copy_80()) // #80
	c.check('int_b ^ rune_a', size81, [size81]u8{}.len, [(int(int_b ^ rune_a) & 1023) + 1]u8{}.len, stored81, [stored81]u8{}.len) // #81
	c.compare('int_b ^ rune_a', size81, value_81()) // #81
	c.compare('stored int_b ^ rune_a', stored81, from_copy_81()) // #81
	c.check('int_a ^ usize_b', size82, [size82]u8{}.len, [(int(int_a ^ usize_b) & 1023) + 1]u8{}.len, stored82, [stored82]u8{}.len) // #82
	c.compare('int_a ^ usize_b', size82, value_82()) // #82
	c.compare('stored int_a ^ usize_b', stored82, from_copy_82()) // #82
	c.check('int_b ^ usize_a', size83, [size83]u8{}.len, [(int(int_b ^ usize_a) & 1023) + 1]u8{}.len, stored83, [stored83]u8{}.len) // #83
	c.compare('int_b ^ usize_a', size83, value_83()) // #83
	c.compare('stored int_b ^ usize_a', stored83, from_copy_83()) // #83
	c.check('int_a ^ isize_b', size84, [size84]u8{}.len, [(int(int_a ^ isize_b) & 1023) + 1]u8{}.len, stored84, [stored84]u8{}.len) // #84
	c.compare('int_a ^ isize_b', size84, value_84()) // #84
	c.compare('stored int_a ^ isize_b', stored84, from_copy_84()) // #84
	c.check('int_b ^ isize_a', size85, [size85]u8{}.len, [(int(int_b ^ isize_a) & 1023) + 1]u8{}.len, stored85, [stored85]u8{}.len) // #85
	c.compare('int_b ^ isize_a', size85, value_85()) // #85
	c.compare('stored int_b ^ isize_a', stored85, from_copy_85()) // #85
	c.check('int_a ^ char_b', size86, [size86]u8{}.len, [(int(int_a ^ char_b) & 1023) + 1]u8{}.len, stored86, [stored86]u8{}.len) // #86
	c.compare('int_a ^ char_b', size86, value_86()) // #86
	c.compare('stored int_a ^ char_b', stored86, from_copy_86()) // #86
	c.check('int_b ^ char_a', size87, [size87]u8{}.len, [(int(int_b ^ char_a) & 1023) + 1]u8{}.len, stored87, [stored87]u8{}.len) // #87
	c.compare('int_b ^ char_a', size87, value_87()) // #87
	c.compare('stored int_b ^ char_a', stored87, from_copy_87()) // #87
	c.check('int_a ^ size_b', size88, [size88]u8{}.len, [(int(int_a ^ size_b) & 1023) + 1]u8{}.len, stored88, [stored88]u8{}.len) // #88
	c.compare('int_a ^ size_b', size88, value_88()) // #88
	c.compare('stored int_a ^ size_b', stored88, from_copy_88()) // #88
	c.check('int_b ^ size_a', size89, [size89]u8{}.len, [(int(int_b ^ size_a) & 1023) + 1]u8{}.len, stored89, [stored89]u8{}.len) // #89
	c.compare('int_b ^ size_a', size89, value_89()) // #89
	c.compare('stored int_b ^ size_a', stored89, from_copy_89()) // #89
}

fn part3(mut c Counter) {
	c.check('lit_a ^ rune_b', size90, [size90]u8{}.len, [(int(lit_a ^ rune_b) & 1023) + 1]u8{}.len, stored90, [stored90]u8{}.len) // #90
	c.compare('lit_a ^ rune_b', size90, value_90()) // #90
	c.compare('stored lit_a ^ rune_b', stored90, from_copy_90()) // #90
	c.check('lit_b ^ rune_a', size91, [size91]u8{}.len, [(int(lit_b ^ rune_a) & 1023) + 1]u8{}.len, stored91, [stored91]u8{}.len) // #91
	c.compare('lit_b ^ rune_a', size91, value_91()) // #91
	c.compare('stored lit_b ^ rune_a', stored91, from_copy_91()) // #91
	c.check('lit_a ^ usize_b', size92, [size92]u8{}.len, [(int(lit_a ^ usize_b) & 1023) + 1]u8{}.len, stored92, [stored92]u8{}.len) // #92
	c.compare('lit_a ^ usize_b', size92, value_92()) // #92
	c.compare('stored lit_a ^ usize_b', stored92, from_copy_92()) // #92
	c.check('lit_b ^ usize_a', size93, [size93]u8{}.len, [(int(lit_b ^ usize_a) & 1023) + 1]u8{}.len, stored93, [stored93]u8{}.len) // #93
	c.compare('lit_b ^ usize_a', size93, value_93()) // #93
	c.compare('stored lit_b ^ usize_a', stored93, from_copy_93()) // #93
	c.check('lit_a ^ isize_b', size94, [size94]u8{}.len, [(int(lit_a ^ isize_b) & 1023) + 1]u8{}.len, stored94, [stored94]u8{}.len) // #94
	c.compare('lit_a ^ isize_b', size94, value_94()) // #94
	c.compare('stored lit_a ^ isize_b', stored94, from_copy_94()) // #94
	c.check('lit_b ^ isize_a', size95, [size95]u8{}.len, [(int(lit_b ^ isize_a) & 1023) + 1]u8{}.len, stored95, [stored95]u8{}.len) // #95
	c.compare('lit_b ^ isize_a', size95, value_95()) // #95
	c.compare('stored lit_b ^ isize_a', stored95, from_copy_95()) // #95
	c.check('lit_a ^ char_b', size96, [size96]u8{}.len, [(int(lit_a ^ char_b) & 1023) + 1]u8{}.len, stored96, [stored96]u8{}.len) // #96
	c.compare('lit_a ^ char_b', size96, value_96()) // #96
	c.compare('stored lit_a ^ char_b', stored96, from_copy_96()) // #96
	c.check('lit_b ^ char_a', size97, [size97]u8{}.len, [(int(lit_b ^ char_a) & 1023) + 1]u8{}.len, stored97, [stored97]u8{}.len) // #97
	c.compare('lit_b ^ char_a', size97, value_97()) // #97
	c.compare('stored lit_b ^ char_a', stored97, from_copy_97()) // #97
	c.check('lit_a ^ size_b', size98, [size98]u8{}.len, [(int(lit_a ^ size_b) & 1023) + 1]u8{}.len, stored98, [stored98]u8{}.len) // #98
	c.compare('lit_a ^ size_b', size98, value_98()) // #98
	c.compare('stored lit_a ^ size_b', stored98, from_copy_98()) // #98
	c.check('lit_b ^ size_a', size99, [size99]u8{}.len, [(int(lit_b ^ size_a) & 1023) + 1]u8{}.len, stored99, [stored99]u8{}.len) // #99
	c.compare('lit_b ^ size_a', size99, value_99()) // #99
	c.compare('stored lit_b ^ size_a', stored99, from_copy_99()) // #99
	c.check('sum_a ^ rune_b', size100, [size100]u8{}.len, [(int(sum_a ^ rune_b) & 1023) + 1]u8{}.len, stored100, [stored100]u8{}.len) // #100
	c.compare('sum_a ^ rune_b', size100, value_100()) // #100
	c.compare('stored sum_a ^ rune_b', stored100, from_copy_100()) // #100
	c.check('sum_b ^ rune_a', size101, [size101]u8{}.len, [(int(sum_b ^ rune_a) & 1023) + 1]u8{}.len, stored101, [stored101]u8{}.len) // #101
	c.compare('sum_b ^ rune_a', size101, value_101()) // #101
	c.compare('stored sum_b ^ rune_a', stored101, from_copy_101()) // #101
	c.check('sum_a ^ usize_b', size102, [size102]u8{}.len, [(int(sum_a ^ usize_b) & 1023) + 1]u8{}.len, stored102, [stored102]u8{}.len) // #102
	c.compare('sum_a ^ usize_b', size102, value_102()) // #102
	c.compare('stored sum_a ^ usize_b', stored102, from_copy_102()) // #102
	c.check('sum_b ^ usize_a', size103, [size103]u8{}.len, [(int(sum_b ^ usize_a) & 1023) + 1]u8{}.len, stored103, [stored103]u8{}.len) // #103
	c.compare('sum_b ^ usize_a', size103, value_103()) // #103
	c.compare('stored sum_b ^ usize_a', stored103, from_copy_103()) // #103
	c.check('sum_a ^ isize_b', size104, [size104]u8{}.len, [(int(sum_a ^ isize_b) & 1023) + 1]u8{}.len, stored104, [stored104]u8{}.len) // #104
	c.compare('sum_a ^ isize_b', size104, value_104()) // #104
	c.compare('stored sum_a ^ isize_b', stored104, from_copy_104()) // #104
	c.check('sum_b ^ isize_a', size105, [size105]u8{}.len, [(int(sum_b ^ isize_a) & 1023) + 1]u8{}.len, stored105, [stored105]u8{}.len) // #105
	c.compare('sum_b ^ isize_a', size105, value_105()) // #105
	c.compare('stored sum_b ^ isize_a', stored105, from_copy_105()) // #105
	c.check('sum_a ^ char_b', size106, [size106]u8{}.len, [(int(sum_a ^ char_b) & 1023) + 1]u8{}.len, stored106, [stored106]u8{}.len) // #106
	c.compare('sum_a ^ char_b', size106, value_106()) // #106
	c.compare('stored sum_a ^ char_b', stored106, from_copy_106()) // #106
	c.check('sum_b ^ char_a', size107, [size107]u8{}.len, [(int(sum_b ^ char_a) & 1023) + 1]u8{}.len, stored107, [stored107]u8{}.len) // #107
	c.compare('sum_b ^ char_a', size107, value_107()) // #107
	c.compare('stored sum_b ^ char_a', stored107, from_copy_107()) // #107
	c.check('sum_a ^ size_b', size108, [size108]u8{}.len, [(int(sum_a ^ size_b) & 1023) + 1]u8{}.len, stored108, [stored108]u8{}.len) // #108
	c.compare('sum_a ^ size_b', size108, value_108()) // #108
	c.compare('stored sum_a ^ size_b', stored108, from_copy_108()) // #108
	c.check('sum_b ^ size_a', size109, [size109]u8{}.len, [(int(sum_b ^ size_a) & 1023) + 1]u8{}.len, stored109, [stored109]u8{}.len) // #109
	c.compare('sum_b ^ size_a', size109, value_109()) // #109
	c.compare('stored sum_b ^ size_a', stored109, from_copy_109()) // #109
	c.check('rune_a ^ i8_b', size110, [size110]u8{}.len, [(int(rune_a ^ i8_b) & 1023) + 1]u8{}.len, stored110, [stored110]u8{}.len) // #110
	c.compare('rune_a ^ i8_b', size110, value_110()) // #110
	c.compare('stored rune_a ^ i8_b', stored110, from_copy_110()) // #110
	c.check('rune_b ^ i8_a', size111, [size111]u8{}.len, [(int(rune_b ^ i8_a) & 1023) + 1]u8{}.len, stored111, [stored111]u8{}.len) // #111
	c.compare('rune_b ^ i8_a', size111, value_111()) // #111
	c.compare('stored rune_b ^ i8_a', stored111, from_copy_111()) // #111
	c.check('rune_a ^ u8_b', size112, [size112]u8{}.len, [(int(rune_a ^ u8_b) & 1023) + 1]u8{}.len, stored112, [stored112]u8{}.len) // #112
	c.compare('rune_a ^ u8_b', size112, value_112()) // #112
	c.compare('stored rune_a ^ u8_b', stored112, from_copy_112()) // #112
	c.check('rune_b ^ u8_a', size113, [size113]u8{}.len, [(int(rune_b ^ u8_a) & 1023) + 1]u8{}.len, stored113, [stored113]u8{}.len) // #113
	c.compare('rune_b ^ u8_a', size113, value_113()) // #113
	c.compare('stored rune_b ^ u8_a', stored113, from_copy_113()) // #113
	c.check('rune_a ^ i16_b', size114, [size114]u8{}.len, [(int(rune_a ^ i16_b) & 1023) + 1]u8{}.len, stored114, [stored114]u8{}.len) // #114
	c.compare('rune_a ^ i16_b', size114, value_114()) // #114
	c.compare('stored rune_a ^ i16_b', stored114, from_copy_114()) // #114
	c.check('rune_b ^ i16_a', size115, [size115]u8{}.len, [(int(rune_b ^ i16_a) & 1023) + 1]u8{}.len, stored115, [stored115]u8{}.len) // #115
	c.compare('rune_b ^ i16_a', size115, value_115()) // #115
	c.compare('stored rune_b ^ i16_a', stored115, from_copy_115()) // #115
	c.check('rune_a ^ u16_b', size116, [size116]u8{}.len, [(int(rune_a ^ u16_b) & 1023) + 1]u8{}.len, stored116, [stored116]u8{}.len) // #116
	c.compare('rune_a ^ u16_b', size116, value_116()) // #116
	c.compare('stored rune_a ^ u16_b', stored116, from_copy_116()) // #116
	c.check('rune_b ^ u16_a', size117, [size117]u8{}.len, [(int(rune_b ^ u16_a) & 1023) + 1]u8{}.len, stored117, [stored117]u8{}.len) // #117
	c.compare('rune_b ^ u16_a', size117, value_117()) // #117
	c.compare('stored rune_b ^ u16_a', stored117, from_copy_117()) // #117
	c.check('rune_a ^ i32_b', size118, [size118]u8{}.len, [(int(rune_a ^ i32_b) & 1023) + 1]u8{}.len, stored118, [stored118]u8{}.len) // #118
	c.compare('rune_a ^ i32_b', size118, value_118()) // #118
	c.compare('stored rune_a ^ i32_b', stored118, from_copy_118()) // #118
	c.check('rune_b ^ i32_a', size119, [size119]u8{}.len, [(int(rune_b ^ i32_a) & 1023) + 1]u8{}.len, stored119, [stored119]u8{}.len) // #119
	c.compare('rune_b ^ i32_a', size119, value_119()) // #119
	c.compare('stored rune_b ^ i32_a', stored119, from_copy_119()) // #119
}

fn part4(mut c Counter) {
	c.check('rune_a ^ u32_b', size120, [size120]u8{}.len, [(int(rune_a ^ u32_b) & 1023) + 1]u8{}.len, stored120, [stored120]u8{}.len) // #120
	c.compare('rune_a ^ u32_b', size120, value_120()) // #120
	c.compare('stored rune_a ^ u32_b', stored120, from_copy_120()) // #120
	c.check('rune_b ^ u32_a', size121, [size121]u8{}.len, [(int(rune_b ^ u32_a) & 1023) + 1]u8{}.len, stored121, [stored121]u8{}.len) // #121
	c.compare('rune_b ^ u32_a', size121, value_121()) // #121
	c.compare('stored rune_b ^ u32_a', stored121, from_copy_121()) // #121
	c.check('rune_a ^ i64_b', size122, [size122]u8{}.len, [(int(rune_a ^ i64_b) & 1023) + 1]u8{}.len, stored122, [stored122]u8{}.len) // #122
	c.compare('rune_a ^ i64_b', size122, value_122()) // #122
	c.compare('stored rune_a ^ i64_b', stored122, from_copy_122()) // #122
	c.check('rune_b ^ i64_a', size123, [size123]u8{}.len, [(int(rune_b ^ i64_a) & 1023) + 1]u8{}.len, stored123, [stored123]u8{}.len) // #123
	c.compare('rune_b ^ i64_a', size123, value_123()) // #123
	c.compare('stored rune_b ^ i64_a', stored123, from_copy_123()) // #123
	c.check('rune_a ^ u64_b', size124, [size124]u8{}.len, [(int(rune_a ^ u64_b) & 1023) + 1]u8{}.len, stored124, [stored124]u8{}.len) // #124
	c.compare('rune_a ^ u64_b', size124, value_124()) // #124
	c.compare('stored rune_a ^ u64_b', stored124, from_copy_124()) // #124
	c.check('rune_b ^ u64_a', size125, [size125]u8{}.len, [(int(rune_b ^ u64_a) & 1023) + 1]u8{}.len, stored125, [stored125]u8{}.len) // #125
	c.compare('rune_b ^ u64_a', size125, value_125()) // #125
	c.compare('stored rune_b ^ u64_a', stored125, from_copy_125()) // #125
	c.check('rune_a ^ int_b', size126, [size126]u8{}.len, [(int(rune_a ^ int_b) & 1023) + 1]u8{}.len, stored126, [stored126]u8{}.len) // #126
	c.compare('rune_a ^ int_b', size126, value_126()) // #126
	c.compare('stored rune_a ^ int_b', stored126, from_copy_126()) // #126
	c.check('rune_b ^ int_a', size127, [size127]u8{}.len, [(int(rune_b ^ int_a) & 1023) + 1]u8{}.len, stored127, [stored127]u8{}.len) // #127
	c.compare('rune_b ^ int_a', size127, value_127()) // #127
	c.compare('stored rune_b ^ int_a', stored127, from_copy_127()) // #127
	c.check('rune_a ^ lit_b', size128, [size128]u8{}.len, [(int(rune_a ^ lit_b) & 1023) + 1]u8{}.len, stored128, [stored128]u8{}.len) // #128
	c.compare('rune_a ^ lit_b', size128, value_128()) // #128
	c.compare('stored rune_a ^ lit_b', stored128, from_copy_128()) // #128
	c.check('rune_b ^ lit_a', size129, [size129]u8{}.len, [(int(rune_b ^ lit_a) & 1023) + 1]u8{}.len, stored129, [stored129]u8{}.len) // #129
	c.compare('rune_b ^ lit_a', size129, value_129()) // #129
	c.compare('stored rune_b ^ lit_a', stored129, from_copy_129()) // #129
	c.check('rune_a ^ sum_b', size130, [size130]u8{}.len, [(int(rune_a ^ sum_b) & 1023) + 1]u8{}.len, stored130, [stored130]u8{}.len) // #130
	c.compare('rune_a ^ sum_b', size130, value_130()) // #130
	c.compare('stored rune_a ^ sum_b', stored130, from_copy_130()) // #130
	c.check('rune_b ^ sum_a', size131, [size131]u8{}.len, [(int(rune_b ^ sum_a) & 1023) + 1]u8{}.len, stored131, [stored131]u8{}.len) // #131
	c.compare('rune_b ^ sum_a', size131, value_131()) // #131
	c.compare('stored rune_b ^ sum_a', stored131, from_copy_131()) // #131
	c.check('rune_a ^ rune_b', size132, [size132]u8{}.len, [(int(rune_a ^ rune_b) & 1023) + 1]u8{}.len, stored132, [stored132]u8{}.len) // #132
	c.compare('rune_a ^ rune_b', size132, value_132()) // #132
	c.compare('stored rune_a ^ rune_b', stored132, from_copy_132()) // #132
	c.check('rune_b ^ rune_a', size133, [size133]u8{}.len, [(int(rune_b ^ rune_a) & 1023) + 1]u8{}.len, stored133, [stored133]u8{}.len) // #133
	c.compare('rune_b ^ rune_a', size133, value_133()) // #133
	c.compare('stored rune_b ^ rune_a', stored133, from_copy_133()) // #133
	c.check('rune_a ^ usize_b', size134, [size134]u8{}.len, [(int(rune_a ^ usize_b) & 1023) + 1]u8{}.len, stored134, [stored134]u8{}.len) // #134
	c.compare('rune_a ^ usize_b', size134, value_134()) // #134
	c.compare('stored rune_a ^ usize_b', stored134, from_copy_134()) // #134
	c.check('rune_b ^ usize_a', size135, [size135]u8{}.len, [(int(rune_b ^ usize_a) & 1023) + 1]u8{}.len, stored135, [stored135]u8{}.len) // #135
	c.compare('rune_b ^ usize_a', size135, value_135()) // #135
	c.compare('stored rune_b ^ usize_a', stored135, from_copy_135()) // #135
	c.check('rune_a ^ isize_b', size136, [size136]u8{}.len, [(int(rune_a ^ isize_b) & 1023) + 1]u8{}.len, stored136, [stored136]u8{}.len) // #136
	c.compare('rune_a ^ isize_b', size136, value_136()) // #136
	c.compare('stored rune_a ^ isize_b', stored136, from_copy_136()) // #136
	c.check('rune_b ^ isize_a', size137, [size137]u8{}.len, [(int(rune_b ^ isize_a) & 1023) + 1]u8{}.len, stored137, [stored137]u8{}.len) // #137
	c.compare('rune_b ^ isize_a', size137, value_137()) // #137
	c.compare('stored rune_b ^ isize_a', stored137, from_copy_137()) // #137
	c.check('rune_a ^ char_b', size138, [size138]u8{}.len, [(int(rune_a ^ char_b) & 1023) + 1]u8{}.len, stored138, [stored138]u8{}.len) // #138
	c.compare('rune_a ^ char_b', size138, value_138()) // #138
	c.compare('stored rune_a ^ char_b', stored138, from_copy_138()) // #138
	c.check('rune_b ^ char_a', size139, [size139]u8{}.len, [(int(rune_b ^ char_a) & 1023) + 1]u8{}.len, stored139, [stored139]u8{}.len) // #139
	c.compare('rune_b ^ char_a', size139, value_139()) // #139
	c.compare('stored rune_b ^ char_a', stored139, from_copy_139()) // #139
	c.check('rune_a ^ size_b', size140, [size140]u8{}.len, [(int(rune_a ^ size_b) & 1023) + 1]u8{}.len, stored140, [stored140]u8{}.len) // #140
	c.compare('rune_a ^ size_b', size140, value_140()) // #140
	c.compare('stored rune_a ^ size_b', stored140, from_copy_140()) // #140
	c.check('rune_b ^ size_a', size141, [size141]u8{}.len, [(int(rune_b ^ size_a) & 1023) + 1]u8{}.len, stored141, [stored141]u8{}.len) // #141
	c.compare('rune_b ^ size_a', size141, value_141()) // #141
	c.compare('stored rune_b ^ size_a', stored141, from_copy_141()) // #141
	c.check('usize_a ^ i8_b', size142, [size142]u8{}.len, [(int(usize_a ^ i8_b) & 1023) + 1]u8{}.len, stored142, [stored142]u8{}.len) // #142
	c.compare('usize_a ^ i8_b', size142, value_142()) // #142
	c.compare('stored usize_a ^ i8_b', stored142, from_copy_142()) // #142
	c.check('usize_b ^ i8_a', size143, [size143]u8{}.len, [(int(usize_b ^ i8_a) & 1023) + 1]u8{}.len, stored143, [stored143]u8{}.len) // #143
	c.compare('usize_b ^ i8_a', size143, value_143()) // #143
	c.compare('stored usize_b ^ i8_a', stored143, from_copy_143()) // #143
	c.check('usize_a ^ u8_b', size144, [size144]u8{}.len, [(int(usize_a ^ u8_b) & 1023) + 1]u8{}.len, stored144, [stored144]u8{}.len) // #144
	c.compare('usize_a ^ u8_b', size144, value_144()) // #144
	c.compare('stored usize_a ^ u8_b', stored144, from_copy_144()) // #144
	c.check('usize_b ^ u8_a', size145, [size145]u8{}.len, [(int(usize_b ^ u8_a) & 1023) + 1]u8{}.len, stored145, [stored145]u8{}.len) // #145
	c.compare('usize_b ^ u8_a', size145, value_145()) // #145
	c.compare('stored usize_b ^ u8_a', stored145, from_copy_145()) // #145
	c.check('usize_a ^ i16_b', size146, [size146]u8{}.len, [(int(usize_a ^ i16_b) & 1023) + 1]u8{}.len, stored146, [stored146]u8{}.len) // #146
	c.compare('usize_a ^ i16_b', size146, value_146()) // #146
	c.compare('stored usize_a ^ i16_b', stored146, from_copy_146()) // #146
	c.check('usize_b ^ i16_a', size147, [size147]u8{}.len, [(int(usize_b ^ i16_a) & 1023) + 1]u8{}.len, stored147, [stored147]u8{}.len) // #147
	c.compare('usize_b ^ i16_a', size147, value_147()) // #147
	c.compare('stored usize_b ^ i16_a', stored147, from_copy_147()) // #147
	c.check('usize_a ^ u16_b', size148, [size148]u8{}.len, [(int(usize_a ^ u16_b) & 1023) + 1]u8{}.len, stored148, [stored148]u8{}.len) // #148
	c.compare('usize_a ^ u16_b', size148, value_148()) // #148
	c.compare('stored usize_a ^ u16_b', stored148, from_copy_148()) // #148
	c.check('usize_b ^ u16_a', size149, [size149]u8{}.len, [(int(usize_b ^ u16_a) & 1023) + 1]u8{}.len, stored149, [stored149]u8{}.len) // #149
	c.compare('usize_b ^ u16_a', size149, value_149()) // #149
	c.compare('stored usize_b ^ u16_a', stored149, from_copy_149()) // #149
}

fn part5(mut c Counter) {
	c.check('usize_a ^ i32_b', size150, [size150]u8{}.len, [(int(usize_a ^ i32_b) & 1023) + 1]u8{}.len, stored150, [stored150]u8{}.len) // #150
	c.compare('usize_a ^ i32_b', size150, value_150()) // #150
	c.compare('stored usize_a ^ i32_b', stored150, from_copy_150()) // #150
	c.check('usize_b ^ i32_a', size151, [size151]u8{}.len, [(int(usize_b ^ i32_a) & 1023) + 1]u8{}.len, stored151, [stored151]u8{}.len) // #151
	c.compare('usize_b ^ i32_a', size151, value_151()) // #151
	c.compare('stored usize_b ^ i32_a', stored151, from_copy_151()) // #151
	c.check('usize_a ^ u32_b', size152, [size152]u8{}.len, [(int(usize_a ^ u32_b) & 1023) + 1]u8{}.len, stored152, [stored152]u8{}.len) // #152
	c.compare('usize_a ^ u32_b', size152, value_152()) // #152
	c.compare('stored usize_a ^ u32_b', stored152, from_copy_152()) // #152
	c.check('usize_b ^ u32_a', size153, [size153]u8{}.len, [(int(usize_b ^ u32_a) & 1023) + 1]u8{}.len, stored153, [stored153]u8{}.len) // #153
	c.compare('usize_b ^ u32_a', size153, value_153()) // #153
	c.compare('stored usize_b ^ u32_a', stored153, from_copy_153()) // #153
	c.check('usize_a ^ i64_b', size154, [size154]u8{}.len, [(int(usize_a ^ i64_b) & 1023) + 1]u8{}.len, stored154, [stored154]u8{}.len) // #154
	c.compare('usize_a ^ i64_b', size154, value_154()) // #154
	c.compare('stored usize_a ^ i64_b', stored154, from_copy_154()) // #154
	c.check('usize_b ^ i64_a', size155, [size155]u8{}.len, [(int(usize_b ^ i64_a) & 1023) + 1]u8{}.len, stored155, [stored155]u8{}.len) // #155
	c.compare('usize_b ^ i64_a', size155, value_155()) // #155
	c.compare('stored usize_b ^ i64_a', stored155, from_copy_155()) // #155
	c.check('usize_a ^ u64_b', size156, [size156]u8{}.len, [(int(usize_a ^ u64_b) & 1023) + 1]u8{}.len, stored156, [stored156]u8{}.len) // #156
	c.compare('usize_a ^ u64_b', size156, value_156()) // #156
	c.compare('stored usize_a ^ u64_b', stored156, from_copy_156()) // #156
	c.check('usize_b ^ u64_a', size157, [size157]u8{}.len, [(int(usize_b ^ u64_a) & 1023) + 1]u8{}.len, stored157, [stored157]u8{}.len) // #157
	c.compare('usize_b ^ u64_a', size157, value_157()) // #157
	c.compare('stored usize_b ^ u64_a', stored157, from_copy_157()) // #157
	c.check('usize_a ^ int_b', size158, [size158]u8{}.len, [(int(usize_a ^ int_b) & 1023) + 1]u8{}.len, stored158, [stored158]u8{}.len) // #158
	c.compare('usize_a ^ int_b', size158, value_158()) // #158
	c.compare('stored usize_a ^ int_b', stored158, from_copy_158()) // #158
	c.check('usize_b ^ int_a', size159, [size159]u8{}.len, [(int(usize_b ^ int_a) & 1023) + 1]u8{}.len, stored159, [stored159]u8{}.len) // #159
	c.compare('usize_b ^ int_a', size159, value_159()) // #159
	c.compare('stored usize_b ^ int_a', stored159, from_copy_159()) // #159
	c.check('usize_a ^ lit_b', size160, [size160]u8{}.len, [(int(usize_a ^ lit_b) & 1023) + 1]u8{}.len, stored160, [stored160]u8{}.len) // #160
	c.compare('usize_a ^ lit_b', size160, value_160()) // #160
	c.compare('stored usize_a ^ lit_b', stored160, from_copy_160()) // #160
	c.check('usize_b ^ lit_a', size161, [size161]u8{}.len, [(int(usize_b ^ lit_a) & 1023) + 1]u8{}.len, stored161, [stored161]u8{}.len) // #161
	c.compare('usize_b ^ lit_a', size161, value_161()) // #161
	c.compare('stored usize_b ^ lit_a', stored161, from_copy_161()) // #161
	c.check('usize_a ^ sum_b', size162, [size162]u8{}.len, [(int(usize_a ^ sum_b) & 1023) + 1]u8{}.len, stored162, [stored162]u8{}.len) // #162
	c.compare('usize_a ^ sum_b', size162, value_162()) // #162
	c.compare('stored usize_a ^ sum_b', stored162, from_copy_162()) // #162
	c.check('usize_b ^ sum_a', size163, [size163]u8{}.len, [(int(usize_b ^ sum_a) & 1023) + 1]u8{}.len, stored163, [stored163]u8{}.len) // #163
	c.compare('usize_b ^ sum_a', size163, value_163()) // #163
	c.compare('stored usize_b ^ sum_a', stored163, from_copy_163()) // #163
	c.check('usize_a ^ rune_b', size164, [size164]u8{}.len, [(int(usize_a ^ rune_b) & 1023) + 1]u8{}.len, stored164, [stored164]u8{}.len) // #164
	c.compare('usize_a ^ rune_b', size164, value_164()) // #164
	c.compare('stored usize_a ^ rune_b', stored164, from_copy_164()) // #164
	c.check('usize_b ^ rune_a', size165, [size165]u8{}.len, [(int(usize_b ^ rune_a) & 1023) + 1]u8{}.len, stored165, [stored165]u8{}.len) // #165
	c.compare('usize_b ^ rune_a', size165, value_165()) // #165
	c.compare('stored usize_b ^ rune_a', stored165, from_copy_165()) // #165
	c.check('usize_a ^ usize_b', size166, [size166]u8{}.len, [(int(usize_a ^ usize_b) & 1023) + 1]u8{}.len, stored166, [stored166]u8{}.len) // #166
	c.compare('usize_a ^ usize_b', size166, value_166()) // #166
	c.compare('stored usize_a ^ usize_b', stored166, from_copy_166()) // #166
	c.check('usize_b ^ usize_a', size167, [size167]u8{}.len, [(int(usize_b ^ usize_a) & 1023) + 1]u8{}.len, stored167, [stored167]u8{}.len) // #167
	c.compare('usize_b ^ usize_a', size167, value_167()) // #167
	c.compare('stored usize_b ^ usize_a', stored167, from_copy_167()) // #167
	c.check('usize_a ^ isize_b', size168, [size168]u8{}.len, [(int(usize_a ^ isize_b) & 1023) + 1]u8{}.len, stored168, [stored168]u8{}.len) // #168
	c.compare('usize_a ^ isize_b', size168, value_168()) // #168
	c.compare('stored usize_a ^ isize_b', stored168, from_copy_168()) // #168
	c.check('usize_b ^ isize_a', size169, [size169]u8{}.len, [(int(usize_b ^ isize_a) & 1023) + 1]u8{}.len, stored169, [stored169]u8{}.len) // #169
	c.compare('usize_b ^ isize_a', size169, value_169()) // #169
	c.compare('stored usize_b ^ isize_a', stored169, from_copy_169()) // #169
	c.check('usize_a ^ char_b', size170, [size170]u8{}.len, [(int(usize_a ^ char_b) & 1023) + 1]u8{}.len, stored170, [stored170]u8{}.len) // #170
	c.compare('usize_a ^ char_b', size170, value_170()) // #170
	c.compare('stored usize_a ^ char_b', stored170, from_copy_170()) // #170
	c.check('usize_b ^ char_a', size171, [size171]u8{}.len, [(int(usize_b ^ char_a) & 1023) + 1]u8{}.len, stored171, [stored171]u8{}.len) // #171
	c.compare('usize_b ^ char_a', size171, value_171()) // #171
	c.compare('stored usize_b ^ char_a', stored171, from_copy_171()) // #171
	c.check('usize_a ^ size_b', size172, [size172]u8{}.len, [(int(usize_a ^ size_b) & 1023) + 1]u8{}.len, stored172, [stored172]u8{}.len) // #172
	c.compare('usize_a ^ size_b', size172, value_172()) // #172
	c.compare('stored usize_a ^ size_b', stored172, from_copy_172()) // #172
	c.check('usize_b ^ size_a', size173, [size173]u8{}.len, [(int(usize_b ^ size_a) & 1023) + 1]u8{}.len, stored173, [stored173]u8{}.len) // #173
	c.compare('usize_b ^ size_a', size173, value_173()) // #173
	c.compare('stored usize_b ^ size_a', stored173, from_copy_173()) // #173
	c.check('isize_a ^ i8_b', size174, [size174]u8{}.len, [(int(isize_a ^ i8_b) & 1023) + 1]u8{}.len, stored174, [stored174]u8{}.len) // #174
	c.compare('isize_a ^ i8_b', size174, value_174()) // #174
	c.compare('stored isize_a ^ i8_b', stored174, from_copy_174()) // #174
	c.check('isize_b ^ i8_a', size175, [size175]u8{}.len, [(int(isize_b ^ i8_a) & 1023) + 1]u8{}.len, stored175, [stored175]u8{}.len) // #175
	c.compare('isize_b ^ i8_a', size175, value_175()) // #175
	c.compare('stored isize_b ^ i8_a', stored175, from_copy_175()) // #175
	c.check('isize_a ^ u8_b', size176, [size176]u8{}.len, [(int(isize_a ^ u8_b) & 1023) + 1]u8{}.len, stored176, [stored176]u8{}.len) // #176
	c.compare('isize_a ^ u8_b', size176, value_176()) // #176
	c.compare('stored isize_a ^ u8_b', stored176, from_copy_176()) // #176
	c.check('isize_b ^ u8_a', size177, [size177]u8{}.len, [(int(isize_b ^ u8_a) & 1023) + 1]u8{}.len, stored177, [stored177]u8{}.len) // #177
	c.compare('isize_b ^ u8_a', size177, value_177()) // #177
	c.compare('stored isize_b ^ u8_a', stored177, from_copy_177()) // #177
	c.check('isize_a ^ i16_b', size178, [size178]u8{}.len, [(int(isize_a ^ i16_b) & 1023) + 1]u8{}.len, stored178, [stored178]u8{}.len) // #178
	c.compare('isize_a ^ i16_b', size178, value_178()) // #178
	c.compare('stored isize_a ^ i16_b', stored178, from_copy_178()) // #178
	c.check('isize_b ^ i16_a', size179, [size179]u8{}.len, [(int(isize_b ^ i16_a) & 1023) + 1]u8{}.len, stored179, [stored179]u8{}.len) // #179
	c.compare('isize_b ^ i16_a', size179, value_179()) // #179
	c.compare('stored isize_b ^ i16_a', stored179, from_copy_179()) // #179
}

fn part6(mut c Counter) {
	c.check('isize_a ^ u16_b', size180, [size180]u8{}.len, [(int(isize_a ^ u16_b) & 1023) + 1]u8{}.len, stored180, [stored180]u8{}.len) // #180
	c.compare('isize_a ^ u16_b', size180, value_180()) // #180
	c.compare('stored isize_a ^ u16_b', stored180, from_copy_180()) // #180
	c.check('isize_b ^ u16_a', size181, [size181]u8{}.len, [(int(isize_b ^ u16_a) & 1023) + 1]u8{}.len, stored181, [stored181]u8{}.len) // #181
	c.compare('isize_b ^ u16_a', size181, value_181()) // #181
	c.compare('stored isize_b ^ u16_a', stored181, from_copy_181()) // #181
	c.check('isize_a ^ i32_b', size182, [size182]u8{}.len, [(int(isize_a ^ i32_b) & 1023) + 1]u8{}.len, stored182, [stored182]u8{}.len) // #182
	c.compare('isize_a ^ i32_b', size182, value_182()) // #182
	c.compare('stored isize_a ^ i32_b', stored182, from_copy_182()) // #182
	c.check('isize_b ^ i32_a', size183, [size183]u8{}.len, [(int(isize_b ^ i32_a) & 1023) + 1]u8{}.len, stored183, [stored183]u8{}.len) // #183
	c.compare('isize_b ^ i32_a', size183, value_183()) // #183
	c.compare('stored isize_b ^ i32_a', stored183, from_copy_183()) // #183
	c.check('isize_a ^ u32_b', size184, [size184]u8{}.len, [(int(isize_a ^ u32_b) & 1023) + 1]u8{}.len, stored184, [stored184]u8{}.len) // #184
	c.compare('isize_a ^ u32_b', size184, value_184()) // #184
	c.compare('stored isize_a ^ u32_b', stored184, from_copy_184()) // #184
	c.check('isize_b ^ u32_a', size185, [size185]u8{}.len, [(int(isize_b ^ u32_a) & 1023) + 1]u8{}.len, stored185, [stored185]u8{}.len) // #185
	c.compare('isize_b ^ u32_a', size185, value_185()) // #185
	c.compare('stored isize_b ^ u32_a', stored185, from_copy_185()) // #185
	c.check('isize_a ^ i64_b', size186, [size186]u8{}.len, [(int(isize_a ^ i64_b) & 1023) + 1]u8{}.len, stored186, [stored186]u8{}.len) // #186
	c.compare('isize_a ^ i64_b', size186, value_186()) // #186
	c.compare('stored isize_a ^ i64_b', stored186, from_copy_186()) // #186
	c.check('isize_b ^ i64_a', size187, [size187]u8{}.len, [(int(isize_b ^ i64_a) & 1023) + 1]u8{}.len, stored187, [stored187]u8{}.len) // #187
	c.compare('isize_b ^ i64_a', size187, value_187()) // #187
	c.compare('stored isize_b ^ i64_a', stored187, from_copy_187()) // #187
	c.check('isize_a ^ u64_b', size188, [size188]u8{}.len, [(int(isize_a ^ u64_b) & 1023) + 1]u8{}.len, stored188, [stored188]u8{}.len) // #188
	c.compare('isize_a ^ u64_b', size188, value_188()) // #188
	c.compare('stored isize_a ^ u64_b', stored188, from_copy_188()) // #188
	c.check('isize_b ^ u64_a', size189, [size189]u8{}.len, [(int(isize_b ^ u64_a) & 1023) + 1]u8{}.len, stored189, [stored189]u8{}.len) // #189
	c.compare('isize_b ^ u64_a', size189, value_189()) // #189
	c.compare('stored isize_b ^ u64_a', stored189, from_copy_189()) // #189
	c.check('isize_a ^ int_b', size190, [size190]u8{}.len, [(int(isize_a ^ int_b) & 1023) + 1]u8{}.len, stored190, [stored190]u8{}.len) // #190
	c.compare('isize_a ^ int_b', size190, value_190()) // #190
	c.compare('stored isize_a ^ int_b', stored190, from_copy_190()) // #190
	c.check('isize_b ^ int_a', size191, [size191]u8{}.len, [(int(isize_b ^ int_a) & 1023) + 1]u8{}.len, stored191, [stored191]u8{}.len) // #191
	c.compare('isize_b ^ int_a', size191, value_191()) // #191
	c.compare('stored isize_b ^ int_a', stored191, from_copy_191()) // #191
	c.check('isize_a ^ lit_b', size192, [size192]u8{}.len, [(int(isize_a ^ lit_b) & 1023) + 1]u8{}.len, stored192, [stored192]u8{}.len) // #192
	c.compare('isize_a ^ lit_b', size192, value_192()) // #192
	c.compare('stored isize_a ^ lit_b', stored192, from_copy_192()) // #192
	c.check('isize_b ^ lit_a', size193, [size193]u8{}.len, [(int(isize_b ^ lit_a) & 1023) + 1]u8{}.len, stored193, [stored193]u8{}.len) // #193
	c.compare('isize_b ^ lit_a', size193, value_193()) // #193
	c.compare('stored isize_b ^ lit_a', stored193, from_copy_193()) // #193
	c.check('isize_a ^ sum_b', size194, [size194]u8{}.len, [(int(isize_a ^ sum_b) & 1023) + 1]u8{}.len, stored194, [stored194]u8{}.len) // #194
	c.compare('isize_a ^ sum_b', size194, value_194()) // #194
	c.compare('stored isize_a ^ sum_b', stored194, from_copy_194()) // #194
	c.check('isize_b ^ sum_a', size195, [size195]u8{}.len, [(int(isize_b ^ sum_a) & 1023) + 1]u8{}.len, stored195, [stored195]u8{}.len) // #195
	c.compare('isize_b ^ sum_a', size195, value_195()) // #195
	c.compare('stored isize_b ^ sum_a', stored195, from_copy_195()) // #195
	c.check('isize_a ^ rune_b', size196, [size196]u8{}.len, [(int(isize_a ^ rune_b) & 1023) + 1]u8{}.len, stored196, [stored196]u8{}.len) // #196
	c.compare('isize_a ^ rune_b', size196, value_196()) // #196
	c.compare('stored isize_a ^ rune_b', stored196, from_copy_196()) // #196
	c.check('isize_b ^ rune_a', size197, [size197]u8{}.len, [(int(isize_b ^ rune_a) & 1023) + 1]u8{}.len, stored197, [stored197]u8{}.len) // #197
	c.compare('isize_b ^ rune_a', size197, value_197()) // #197
	c.compare('stored isize_b ^ rune_a', stored197, from_copy_197()) // #197
	c.check('isize_a ^ usize_b', size198, [size198]u8{}.len, [(int(isize_a ^ usize_b) & 1023) + 1]u8{}.len, stored198, [stored198]u8{}.len) // #198
	c.compare('isize_a ^ usize_b', size198, value_198()) // #198
	c.compare('stored isize_a ^ usize_b', stored198, from_copy_198()) // #198
	c.check('isize_b ^ usize_a', size199, [size199]u8{}.len, [(int(isize_b ^ usize_a) & 1023) + 1]u8{}.len, stored199, [stored199]u8{}.len) // #199
	c.compare('isize_b ^ usize_a', size199, value_199()) // #199
	c.compare('stored isize_b ^ usize_a', stored199, from_copy_199()) // #199
	c.check('isize_a ^ isize_b', size200, [size200]u8{}.len, [(int(isize_a ^ isize_b) & 1023) + 1]u8{}.len, stored200, [stored200]u8{}.len) // #200
	c.compare('isize_a ^ isize_b', size200, value_200()) // #200
	c.compare('stored isize_a ^ isize_b', stored200, from_copy_200()) // #200
	c.check('isize_b ^ isize_a', size201, [size201]u8{}.len, [(int(isize_b ^ isize_a) & 1023) + 1]u8{}.len, stored201, [stored201]u8{}.len) // #201
	c.compare('isize_b ^ isize_a', size201, value_201()) // #201
	c.compare('stored isize_b ^ isize_a', stored201, from_copy_201()) // #201
	c.check('isize_a ^ char_b', size202, [size202]u8{}.len, [(int(isize_a ^ char_b) & 1023) + 1]u8{}.len, stored202, [stored202]u8{}.len) // #202
	c.compare('isize_a ^ char_b', size202, value_202()) // #202
	c.compare('stored isize_a ^ char_b', stored202, from_copy_202()) // #202
	c.check('isize_b ^ char_a', size203, [size203]u8{}.len, [(int(isize_b ^ char_a) & 1023) + 1]u8{}.len, stored203, [stored203]u8{}.len) // #203
	c.compare('isize_b ^ char_a', size203, value_203()) // #203
	c.compare('stored isize_b ^ char_a', stored203, from_copy_203()) // #203
	c.check('isize_a ^ size_b', size204, [size204]u8{}.len, [(int(isize_a ^ size_b) & 1023) + 1]u8{}.len, stored204, [stored204]u8{}.len) // #204
	c.compare('isize_a ^ size_b', size204, value_204()) // #204
	c.compare('stored isize_a ^ size_b', stored204, from_copy_204()) // #204
	c.check('isize_b ^ size_a', size205, [size205]u8{}.len, [(int(isize_b ^ size_a) & 1023) + 1]u8{}.len, stored205, [stored205]u8{}.len) // #205
	c.compare('isize_b ^ size_a', size205, value_205()) // #205
	c.compare('stored isize_b ^ size_a', stored205, from_copy_205()) // #205
	c.check('char_a ^ i8_b', size206, [size206]u8{}.len, [(int(char_a ^ i8_b) & 1023) + 1]u8{}.len, stored206, [stored206]u8{}.len) // #206
	c.compare('char_a ^ i8_b', size206, value_206()) // #206
	c.compare('stored char_a ^ i8_b', stored206, from_copy_206()) // #206
	c.check('char_b ^ i8_a', size207, [size207]u8{}.len, [(int(char_b ^ i8_a) & 1023) + 1]u8{}.len, stored207, [stored207]u8{}.len) // #207
	c.compare('char_b ^ i8_a', size207, value_207()) // #207
	c.compare('stored char_b ^ i8_a', stored207, from_copy_207()) // #207
	c.check('char_a ^ u8_b', size208, [size208]u8{}.len, [(int(char_a ^ u8_b) & 1023) + 1]u8{}.len, stored208, [stored208]u8{}.len) // #208
	c.compare('char_a ^ u8_b', size208, value_208()) // #208
	c.compare('stored char_a ^ u8_b', stored208, from_copy_208()) // #208
	c.check('char_b ^ u8_a', size209, [size209]u8{}.len, [(int(char_b ^ u8_a) & 1023) + 1]u8{}.len, stored209, [stored209]u8{}.len) // #209
	c.compare('char_b ^ u8_a', size209, value_209()) // #209
	c.compare('stored char_b ^ u8_a', stored209, from_copy_209()) // #209
}

fn part7(mut c Counter) {
	c.check('char_a ^ i16_b', size210, [size210]u8{}.len, [(int(char_a ^ i16_b) & 1023) + 1]u8{}.len, stored210, [stored210]u8{}.len) // #210
	c.compare('char_a ^ i16_b', size210, value_210()) // #210
	c.compare('stored char_a ^ i16_b', stored210, from_copy_210()) // #210
	c.check('char_b ^ i16_a', size211, [size211]u8{}.len, [(int(char_b ^ i16_a) & 1023) + 1]u8{}.len, stored211, [stored211]u8{}.len) // #211
	c.compare('char_b ^ i16_a', size211, value_211()) // #211
	c.compare('stored char_b ^ i16_a', stored211, from_copy_211()) // #211
	c.check('char_a ^ u16_b', size212, [size212]u8{}.len, [(int(char_a ^ u16_b) & 1023) + 1]u8{}.len, stored212, [stored212]u8{}.len) // #212
	c.compare('char_a ^ u16_b', size212, value_212()) // #212
	c.compare('stored char_a ^ u16_b', stored212, from_copy_212()) // #212
	c.check('char_b ^ u16_a', size213, [size213]u8{}.len, [(int(char_b ^ u16_a) & 1023) + 1]u8{}.len, stored213, [stored213]u8{}.len) // #213
	c.compare('char_b ^ u16_a', size213, value_213()) // #213
	c.compare('stored char_b ^ u16_a', stored213, from_copy_213()) // #213
	c.check('char_a ^ i32_b', size214, [size214]u8{}.len, [(int(char_a ^ i32_b) & 1023) + 1]u8{}.len, stored214, [stored214]u8{}.len) // #214
	c.compare('char_a ^ i32_b', size214, value_214()) // #214
	c.compare('stored char_a ^ i32_b', stored214, from_copy_214()) // #214
	c.check('char_b ^ i32_a', size215, [size215]u8{}.len, [(int(char_b ^ i32_a) & 1023) + 1]u8{}.len, stored215, [stored215]u8{}.len) // #215
	c.compare('char_b ^ i32_a', size215, value_215()) // #215
	c.compare('stored char_b ^ i32_a', stored215, from_copy_215()) // #215
	c.check('char_a ^ u32_b', size216, [size216]u8{}.len, [(int(char_a ^ u32_b) & 1023) + 1]u8{}.len, stored216, [stored216]u8{}.len) // #216
	c.compare('char_a ^ u32_b', size216, value_216()) // #216
	c.compare('stored char_a ^ u32_b', stored216, from_copy_216()) // #216
	c.check('char_b ^ u32_a', size217, [size217]u8{}.len, [(int(char_b ^ u32_a) & 1023) + 1]u8{}.len, stored217, [stored217]u8{}.len) // #217
	c.compare('char_b ^ u32_a', size217, value_217()) // #217
	c.compare('stored char_b ^ u32_a', stored217, from_copy_217()) // #217
	c.check('char_a ^ i64_b', size218, [size218]u8{}.len, [(int(char_a ^ i64_b) & 1023) + 1]u8{}.len, stored218, [stored218]u8{}.len) // #218
	c.compare('char_a ^ i64_b', size218, value_218()) // #218
	c.compare('stored char_a ^ i64_b', stored218, from_copy_218()) // #218
	c.check('char_b ^ i64_a', size219, [size219]u8{}.len, [(int(char_b ^ i64_a) & 1023) + 1]u8{}.len, stored219, [stored219]u8{}.len) // #219
	c.compare('char_b ^ i64_a', size219, value_219()) // #219
	c.compare('stored char_b ^ i64_a', stored219, from_copy_219()) // #219
	c.check('char_a ^ u64_b', size220, [size220]u8{}.len, [(int(char_a ^ u64_b) & 1023) + 1]u8{}.len, stored220, [stored220]u8{}.len) // #220
	c.compare('char_a ^ u64_b', size220, value_220()) // #220
	c.compare('stored char_a ^ u64_b', stored220, from_copy_220()) // #220
	c.check('char_b ^ u64_a', size221, [size221]u8{}.len, [(int(char_b ^ u64_a) & 1023) + 1]u8{}.len, stored221, [stored221]u8{}.len) // #221
	c.compare('char_b ^ u64_a', size221, value_221()) // #221
	c.compare('stored char_b ^ u64_a', stored221, from_copy_221()) // #221
	c.check('char_a ^ int_b', size222, [size222]u8{}.len, [(int(char_a ^ int_b) & 1023) + 1]u8{}.len, stored222, [stored222]u8{}.len) // #222
	c.compare('char_a ^ int_b', size222, value_222()) // #222
	c.compare('stored char_a ^ int_b', stored222, from_copy_222()) // #222
	c.check('char_b ^ int_a', size223, [size223]u8{}.len, [(int(char_b ^ int_a) & 1023) + 1]u8{}.len, stored223, [stored223]u8{}.len) // #223
	c.compare('char_b ^ int_a', size223, value_223()) // #223
	c.compare('stored char_b ^ int_a', stored223, from_copy_223()) // #223
	c.check('char_a ^ lit_b', size224, [size224]u8{}.len, [(int(char_a ^ lit_b) & 1023) + 1]u8{}.len, stored224, [stored224]u8{}.len) // #224
	c.compare('char_a ^ lit_b', size224, value_224()) // #224
	c.compare('stored char_a ^ lit_b', stored224, from_copy_224()) // #224
	c.check('char_b ^ lit_a', size225, [size225]u8{}.len, [(int(char_b ^ lit_a) & 1023) + 1]u8{}.len, stored225, [stored225]u8{}.len) // #225
	c.compare('char_b ^ lit_a', size225, value_225()) // #225
	c.compare('stored char_b ^ lit_a', stored225, from_copy_225()) // #225
	c.check('char_a ^ sum_b', size226, [size226]u8{}.len, [(int(char_a ^ sum_b) & 1023) + 1]u8{}.len, stored226, [stored226]u8{}.len) // #226
	c.compare('char_a ^ sum_b', size226, value_226()) // #226
	c.compare('stored char_a ^ sum_b', stored226, from_copy_226()) // #226
	c.check('char_b ^ sum_a', size227, [size227]u8{}.len, [(int(char_b ^ sum_a) & 1023) + 1]u8{}.len, stored227, [stored227]u8{}.len) // #227
	c.compare('char_b ^ sum_a', size227, value_227()) // #227
	c.compare('stored char_b ^ sum_a', stored227, from_copy_227()) // #227
	c.check('char_a ^ rune_b', size228, [size228]u8{}.len, [(int(char_a ^ rune_b) & 1023) + 1]u8{}.len, stored228, [stored228]u8{}.len) // #228
	c.compare('char_a ^ rune_b', size228, value_228()) // #228
	c.compare('stored char_a ^ rune_b', stored228, from_copy_228()) // #228
	c.check('char_b ^ rune_a', size229, [size229]u8{}.len, [(int(char_b ^ rune_a) & 1023) + 1]u8{}.len, stored229, [stored229]u8{}.len) // #229
	c.compare('char_b ^ rune_a', size229, value_229()) // #229
	c.compare('stored char_b ^ rune_a', stored229, from_copy_229()) // #229
	c.check('char_a ^ usize_b', size230, [size230]u8{}.len, [(int(char_a ^ usize_b) & 1023) + 1]u8{}.len, stored230, [stored230]u8{}.len) // #230
	c.compare('char_a ^ usize_b', size230, value_230()) // #230
	c.compare('stored char_a ^ usize_b', stored230, from_copy_230()) // #230
	c.check('char_b ^ usize_a', size231, [size231]u8{}.len, [(int(char_b ^ usize_a) & 1023) + 1]u8{}.len, stored231, [stored231]u8{}.len) // #231
	c.compare('char_b ^ usize_a', size231, value_231()) // #231
	c.compare('stored char_b ^ usize_a', stored231, from_copy_231()) // #231
	c.check('char_a ^ isize_b', size232, [size232]u8{}.len, [(int(char_a ^ isize_b) & 1023) + 1]u8{}.len, stored232, [stored232]u8{}.len) // #232
	c.compare('char_a ^ isize_b', size232, value_232()) // #232
	c.compare('stored char_a ^ isize_b', stored232, from_copy_232()) // #232
	c.check('char_b ^ isize_a', size233, [size233]u8{}.len, [(int(char_b ^ isize_a) & 1023) + 1]u8{}.len, stored233, [stored233]u8{}.len) // #233
	c.compare('char_b ^ isize_a', size233, value_233()) // #233
	c.compare('stored char_b ^ isize_a', stored233, from_copy_233()) // #233
	c.check('char_a ^ char_b', size234, [size234]u8{}.len, [(int(char_a ^ char_b) & 1023) + 1]u8{}.len, stored234, [stored234]u8{}.len) // #234
	c.compare('char_a ^ char_b', size234, value_234()) // #234
	c.compare('stored char_a ^ char_b', stored234, from_copy_234()) // #234
	c.check('char_b ^ char_a', size235, [size235]u8{}.len, [(int(char_b ^ char_a) & 1023) + 1]u8{}.len, stored235, [stored235]u8{}.len) // #235
	c.compare('char_b ^ char_a', size235, value_235()) // #235
	c.compare('stored char_b ^ char_a', stored235, from_copy_235()) // #235
	c.check('char_a ^ size_b', size236, [size236]u8{}.len, [(int(char_a ^ size_b) & 1023) + 1]u8{}.len, stored236, [stored236]u8{}.len) // #236
	c.compare('char_a ^ size_b', size236, value_236()) // #236
	c.compare('stored char_a ^ size_b', stored236, from_copy_236()) // #236
	c.check('char_b ^ size_a', size237, [size237]u8{}.len, [(int(char_b ^ size_a) & 1023) + 1]u8{}.len, stored237, [stored237]u8{}.len) // #237
	c.compare('char_b ^ size_a', size237, value_237()) // #237
	c.compare('stored char_b ^ size_a', stored237, from_copy_237()) // #237
	c.check('size_a ^ i8_b', size238, [size238]u8{}.len, [(int(size_a ^ i8_b) & 1023) + 1]u8{}.len, stored238, [stored238]u8{}.len) // #238
	c.compare('size_a ^ i8_b', size238, value_238()) // #238
	c.compare('stored size_a ^ i8_b', stored238, from_copy_238()) // #238
	c.check('size_b ^ i8_a', size239, [size239]u8{}.len, [(int(size_b ^ i8_a) & 1023) + 1]u8{}.len, stored239, [stored239]u8{}.len) // #239
	c.compare('size_b ^ i8_a', size239, value_239()) // #239
	c.compare('stored size_b ^ i8_a', stored239, from_copy_239()) // #239
}

fn part8(mut c Counter) {
	c.check('size_a ^ u8_b', size240, [size240]u8{}.len, [(int(size_a ^ u8_b) & 1023) + 1]u8{}.len, stored240, [stored240]u8{}.len) // #240
	c.compare('size_a ^ u8_b', size240, value_240()) // #240
	c.compare('stored size_a ^ u8_b', stored240, from_copy_240()) // #240
	c.check('size_b ^ u8_a', size241, [size241]u8{}.len, [(int(size_b ^ u8_a) & 1023) + 1]u8{}.len, stored241, [stored241]u8{}.len) // #241
	c.compare('size_b ^ u8_a', size241, value_241()) // #241
	c.compare('stored size_b ^ u8_a', stored241, from_copy_241()) // #241
	c.check('size_a ^ i16_b', size242, [size242]u8{}.len, [(int(size_a ^ i16_b) & 1023) + 1]u8{}.len, stored242, [stored242]u8{}.len) // #242
	c.compare('size_a ^ i16_b', size242, value_242()) // #242
	c.compare('stored size_a ^ i16_b', stored242, from_copy_242()) // #242
	c.check('size_b ^ i16_a', size243, [size243]u8{}.len, [(int(size_b ^ i16_a) & 1023) + 1]u8{}.len, stored243, [stored243]u8{}.len) // #243
	c.compare('size_b ^ i16_a', size243, value_243()) // #243
	c.compare('stored size_b ^ i16_a', stored243, from_copy_243()) // #243
	c.check('size_a ^ u16_b', size244, [size244]u8{}.len, [(int(size_a ^ u16_b) & 1023) + 1]u8{}.len, stored244, [stored244]u8{}.len) // #244
	c.compare('size_a ^ u16_b', size244, value_244()) // #244
	c.compare('stored size_a ^ u16_b', stored244, from_copy_244()) // #244
	c.check('size_b ^ u16_a', size245, [size245]u8{}.len, [(int(size_b ^ u16_a) & 1023) + 1]u8{}.len, stored245, [stored245]u8{}.len) // #245
	c.compare('size_b ^ u16_a', size245, value_245()) // #245
	c.compare('stored size_b ^ u16_a', stored245, from_copy_245()) // #245
	c.check('size_a ^ i32_b', size246, [size246]u8{}.len, [(int(size_a ^ i32_b) & 1023) + 1]u8{}.len, stored246, [stored246]u8{}.len) // #246
	c.compare('size_a ^ i32_b', size246, value_246()) // #246
	c.compare('stored size_a ^ i32_b', stored246, from_copy_246()) // #246
	c.check('size_b ^ i32_a', size247, [size247]u8{}.len, [(int(size_b ^ i32_a) & 1023) + 1]u8{}.len, stored247, [stored247]u8{}.len) // #247
	c.compare('size_b ^ i32_a', size247, value_247()) // #247
	c.compare('stored size_b ^ i32_a', stored247, from_copy_247()) // #247
	c.check('size_a ^ u32_b', size248, [size248]u8{}.len, [(int(size_a ^ u32_b) & 1023) + 1]u8{}.len, stored248, [stored248]u8{}.len) // #248
	c.compare('size_a ^ u32_b', size248, value_248()) // #248
	c.compare('stored size_a ^ u32_b', stored248, from_copy_248()) // #248
	c.check('size_b ^ u32_a', size249, [size249]u8{}.len, [(int(size_b ^ u32_a) & 1023) + 1]u8{}.len, stored249, [stored249]u8{}.len) // #249
	c.compare('size_b ^ u32_a', size249, value_249()) // #249
	c.compare('stored size_b ^ u32_a', stored249, from_copy_249()) // #249
	c.check('size_a ^ i64_b', size250, [size250]u8{}.len, [(int(size_a ^ i64_b) & 1023) + 1]u8{}.len, stored250, [stored250]u8{}.len) // #250
	c.compare('size_a ^ i64_b', size250, value_250()) // #250
	c.compare('stored size_a ^ i64_b', stored250, from_copy_250()) // #250
	c.check('size_b ^ i64_a', size251, [size251]u8{}.len, [(int(size_b ^ i64_a) & 1023) + 1]u8{}.len, stored251, [stored251]u8{}.len) // #251
	c.compare('size_b ^ i64_a', size251, value_251()) // #251
	c.compare('stored size_b ^ i64_a', stored251, from_copy_251()) // #251
	c.check('size_a ^ u64_b', size252, [size252]u8{}.len, [(int(size_a ^ u64_b) & 1023) + 1]u8{}.len, stored252, [stored252]u8{}.len) // #252
	c.compare('size_a ^ u64_b', size252, value_252()) // #252
	c.compare('stored size_a ^ u64_b', stored252, from_copy_252()) // #252
	c.check('size_b ^ u64_a', size253, [size253]u8{}.len, [(int(size_b ^ u64_a) & 1023) + 1]u8{}.len, stored253, [stored253]u8{}.len) // #253
	c.compare('size_b ^ u64_a', size253, value_253()) // #253
	c.compare('stored size_b ^ u64_a', stored253, from_copy_253()) // #253
	c.check('size_a ^ int_b', size254, [size254]u8{}.len, [(int(size_a ^ int_b) & 1023) + 1]u8{}.len, stored254, [stored254]u8{}.len) // #254
	c.compare('size_a ^ int_b', size254, value_254()) // #254
	c.compare('stored size_a ^ int_b', stored254, from_copy_254()) // #254
	c.check('size_b ^ int_a', size255, [size255]u8{}.len, [(int(size_b ^ int_a) & 1023) + 1]u8{}.len, stored255, [stored255]u8{}.len) // #255
	c.compare('size_b ^ int_a', size255, value_255()) // #255
	c.compare('stored size_b ^ int_a', stored255, from_copy_255()) // #255
	c.check('size_a ^ lit_b', size256, [size256]u8{}.len, [(int(size_a ^ lit_b) & 1023) + 1]u8{}.len, stored256, [stored256]u8{}.len) // #256
	c.compare('size_a ^ lit_b', size256, value_256()) // #256
	c.compare('stored size_a ^ lit_b', stored256, from_copy_256()) // #256
	c.check('size_b ^ lit_a', size257, [size257]u8{}.len, [(int(size_b ^ lit_a) & 1023) + 1]u8{}.len, stored257, [stored257]u8{}.len) // #257
	c.compare('size_b ^ lit_a', size257, value_257()) // #257
	c.compare('stored size_b ^ lit_a', stored257, from_copy_257()) // #257
	c.check('size_a ^ sum_b', size258, [size258]u8{}.len, [(int(size_a ^ sum_b) & 1023) + 1]u8{}.len, stored258, [stored258]u8{}.len) // #258
	c.compare('size_a ^ sum_b', size258, value_258()) // #258
	c.compare('stored size_a ^ sum_b', stored258, from_copy_258()) // #258
	c.check('size_b ^ sum_a', size259, [size259]u8{}.len, [(int(size_b ^ sum_a) & 1023) + 1]u8{}.len, stored259, [stored259]u8{}.len) // #259
	c.compare('size_b ^ sum_a', size259, value_259()) // #259
	c.compare('stored size_b ^ sum_a', stored259, from_copy_259()) // #259
	c.check('size_a ^ rune_b', size260, [size260]u8{}.len, [(int(size_a ^ rune_b) & 1023) + 1]u8{}.len, stored260, [stored260]u8{}.len) // #260
	c.compare('size_a ^ rune_b', size260, value_260()) // #260
	c.compare('stored size_a ^ rune_b', stored260, from_copy_260()) // #260
	c.check('size_b ^ rune_a', size261, [size261]u8{}.len, [(int(size_b ^ rune_a) & 1023) + 1]u8{}.len, stored261, [stored261]u8{}.len) // #261
	c.compare('size_b ^ rune_a', size261, value_261()) // #261
	c.compare('stored size_b ^ rune_a', stored261, from_copy_261()) // #261
	c.check('size_a ^ usize_b', size262, [size262]u8{}.len, [(int(size_a ^ usize_b) & 1023) + 1]u8{}.len, stored262, [stored262]u8{}.len) // #262
	c.compare('size_a ^ usize_b', size262, value_262()) // #262
	c.compare('stored size_a ^ usize_b', stored262, from_copy_262()) // #262
	c.check('size_b ^ usize_a', size263, [size263]u8{}.len, [(int(size_b ^ usize_a) & 1023) + 1]u8{}.len, stored263, [stored263]u8{}.len) // #263
	c.compare('size_b ^ usize_a', size263, value_263()) // #263
	c.compare('stored size_b ^ usize_a', stored263, from_copy_263()) // #263
	c.check('size_a ^ isize_b', size264, [size264]u8{}.len, [(int(size_a ^ isize_b) & 1023) + 1]u8{}.len, stored264, [stored264]u8{}.len) // #264
	c.compare('size_a ^ isize_b', size264, value_264()) // #264
	c.compare('stored size_a ^ isize_b', stored264, from_copy_264()) // #264
	c.check('size_b ^ isize_a', size265, [size265]u8{}.len, [(int(size_b ^ isize_a) & 1023) + 1]u8{}.len, stored265, [stored265]u8{}.len) // #265
	c.compare('size_b ^ isize_a', size265, value_265()) // #265
	c.compare('stored size_b ^ isize_a', stored265, from_copy_265()) // #265
	c.check('size_a ^ char_b', size266, [size266]u8{}.len, [(int(size_a ^ char_b) & 1023) + 1]u8{}.len, stored266, [stored266]u8{}.len) // #266
	c.compare('size_a ^ char_b', size266, value_266()) // #266
	c.compare('stored size_a ^ char_b', stored266, from_copy_266()) // #266
	c.check('size_b ^ char_a', size267, [size267]u8{}.len, [(int(size_b ^ char_a) & 1023) + 1]u8{}.len, stored267, [stored267]u8{}.len) // #267
	c.compare('size_b ^ char_a', size267, value_267()) // #267
	c.compare('stored size_b ^ char_a', stored267, from_copy_267()) // #267
	c.check('size_a ^ size_b', size268, [size268]u8{}.len, [(int(size_a ^ size_b) & 1023) + 1]u8{}.len, stored268, [stored268]u8{}.len) // #268
	c.compare('size_a ^ size_b', size268, value_268()) // #268
	c.compare('stored size_a ^ size_b', stored268, from_copy_268()) // #268
	c.check('size_b ^ size_a', size269, [size269]u8{}.len, [(int(size_b ^ size_a) & 1023) + 1]u8{}.len, stored269, [stored269]u8{}.len) // #269
	c.compare('size_b ^ size_a', size269, value_269()) // #269
	c.compare('stored size_b ^ size_a', stored269, from_copy_269()) // #269
}

fn main() {
	mut c := Counter{}
	part0(mut c)
	part1(mut c)
	part2(mut c)
	part3(mut c)
	part4(mut c)
	part5(mut c)
	part6(mut c)
	part7(mut c)
	part8(mut c)
	println('different lengths: ${c.lengths}')
	eprintln('different functions: ${c.functions}')
}
