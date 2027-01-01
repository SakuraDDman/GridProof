import SharedStart
import Phase17_1B0
import Phase17_1B1
import Phase17_1B2
import Phase17_1B3
import Phase17_1B4
import Phase17_1B5
import Phase17_1B6
import Phase17_1B7
import Phase17_1B8
import Phase17_1B9
import Phase17_1B10
import Phase17_1B11
import Phase17_1B12
import Phase17_1B13
import Phase17_1B14
import Phase17_1B15
import Phase17_1B16
import Phase17_1B17
import Phase17_1B18
import Phase17_1B19
import Phase17_1B20
import Phase17_1B21
import Phase17_1B22
import Phase17_1B23
import Phase17_1B24
import Phase17_1B25
import Phase17_1B26
import Phase17_1B27
import Phase17_1B28
import Phase17_1B29
import Phase17_1B30
import Phase17_1B31
import Phase17_1B32
import Phase17_1B33
import Phase17_1B34
import Phase17_1B35
import Phase17_1B36
import Phase17_1B37
import Phase17_1B38
import Phase17_1B39
import Phase17_1B40
import Phase17_1B41
import Phase17_1B42
import Phase17_1B43
import Phase17_1B44
import Phase17_1B45
import Phase17_1B46
import Phase17_1B47
import Phase17_1B48
import Phase17_1B49
import Phase17_1B50
import Phase17_1B51
import Phase17_1B52
import Phase17_1B53
import Phase17_1B54
import Phase17_1B55
import Phase17_1B56
import Phase17_1B57
import Phase17_1B58
import Phase17_1B59
import Phase17_1B60
import Phase17_1B61
import Phase17_1B62
import Phase17_1B63
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
def Phase17_1_t0 : Catalog := (.node 2764465772365030 12520 Phase17_1B0 Phase17_1B1)
def Phase17_1_t1 : Catalog := (.node 5813374886447847 12569 Phase17_1B2 Phase17_1B3)
def Phase17_1_t2 : Catalog := (.node 2766518486823904 12813 Phase17_1_t0 Phase17_1_t1)
def Phase17_1_t3 : Catalog := (.node 17297457772423353 12560 Phase17_1B4 Phase17_1B5)
def Phase17_1_t4 : Catalog := (.node 17927676572423918 11705 Phase17_1B6 Phase17_1B7)
def Phase17_1_t5 : Catalog := (.node 17927396406911193 12087 Phase17_1_t3 Phase17_1_t4)
def Phase17_1_t6 : Catalog := (.node 5978492572744662 12590 Phase17_1_t2 Phase17_1_t5)
def Phase17_1_t7 : Catalog := (.node 18092808172784268 12586 Phase17_1B8 Phase17_1B9)
def Phase17_1_t8 : Catalog := (.node 19416190934278248 12686 Phase17_1B10 Phase17_1B11)
def Phase17_1_t9 : Catalog := (.node 19218483858319698 12323 Phase17_1_t7 Phase17_1_t8)
def Phase17_1_t10 : Catalog := (.node 23052838945142931 12683 Phase17_1B12 Phase17_1B13)
def Phase17_1_t11 : Catalog := (.node 34531963343668656 12798 Phase17_1B14 Phase17_1B15)
def Phase17_1_t12 : Catalog := (.node 23053615372799488 12440 Phase17_1_t10 Phase17_1_t11)
def Phase17_1_t13 : Catalog := (.node 23006398972383807 12747 Phase17_1_t9 Phase17_1_t12)
def Phase17_1_t14 : Catalog := (.node 18069188444818524 12765 Phase17_1_t6 Phase17_1_t13)
def Phase17_1_t15 : Catalog := (.node 34728783872701515 12745 Phase17_1B16 Phase17_1B17)
def Phase17_1_t16 : Catalog := (.node 51942169286821959 12626 Phase17_1B18 Phase17_1B19)
def Phase17_1_t17 : Catalog := (.node 35146299743672895 12718 Phase17_1_t15 Phase17_1_t16)
def Phase17_1_t18 : Catalog := (.node 52301970416121160 12822 Phase17_1B20 Phase17_1B21)
def Phase17_1_t19 : Catalog := (.node 52364988572424054 12745 Phase17_1B22 Phase17_1B23)
def Phase17_1_t20 : Catalog := (.node 52304588543685993 12756 Phase17_1_t18 Phase17_1_t19)
def Phase17_1_t21 : Catalog := (.node 52301711458400665 12735 Phase17_1_t17 Phase17_1_t20)
def Phase17_1_t22 : Catalog := (.node 53640990572429758 12732 Phase17_1B24 Phase17_1B25)
def Phase17_1_t23 : Catalog := (.node 53790685772786205 12450 Phase17_1B26 Phase17_1B27)
def Phase17_1_t24 : Catalog := (.node 53785426845232509 12659 Phase17_1_t22 Phase17_1_t23)
def Phase17_1_t25 : Catalog := (.node 57443256816121215 12777 Phase17_1B28 Phase17_1B29)
def Phase17_1_t26 : Catalog := (.node 57469154848540493 12518 Phase17_1B30 Phase17_1B31)
def Phase17_1_t27 : Catalog := (.node 57467366172383742 12536 Phase17_1_t25 Phase17_1_t26)
def Phase17_1_t28 : Catalog := (.node 53808958972799497 12298 Phase17_1_t24 Phase17_1_t27)
def Phase17_1_t29 : Catalog := (.node 52934483372424080 12811 Phase17_1_t21 Phase17_1_t28)
def Phase17_1_t30 : Catalog := (.node 34586979743686714 12828 Phase17_1_t14 Phase17_1_t29)
def Phase17_1_t31 : Catalog := (.node 57611999334476696 12412 Phase17_1B32 Phase17_1B33)
def Phase17_1_t32 : Catalog := (.node 57633001743667217 12221 Phase17_1B34 Phase17_1B35)
def Phase17_1_t33 : Catalog := (.node 57632732130931353 12250 Phase17_1_t31 Phase17_1_t32)
def Phase17_1_t34 : Catalog := (.node 58057398414941837 12233 Phase17_1B36 Phase17_1B37)
def Phase17_1_t35 : Catalog := (.node 68925506544081991 12738 Phase17_1B38 Phase17_1B39)
def Phase17_1_t36 : Catalog := (.node 58112188972383801 12327 Phase17_1_t34 Phase17_1_t35)
def Phase17_1_t37 : Catalog := (.node 58036371743607684 12591 Phase17_1_t33 Phase17_1_t36)
def Phase17_1_t38 : Catalog := (.node 68953522886467665 11970 Phase17_1B40 Phase17_1B41)
def Phase17_1_t39 : Catalog := (.node 68954480572838640 12794 Phase17_1B42 Phase17_1B43)
def Phase17_1_t40 : Catalog := (.node 68953594172423973 12496 Phase17_1_t38 Phase17_1_t39)
def Phase17_1_t41 : Catalog := (.node 68969567334516106 12769 Phase17_1B44 Phase17_1B45)
def Phase17_1_t42 : Catalog := (.node 69090927772423326 12417 Phase17_1B46 Phase17_1B47)
def Phase17_1_t43 : Catalog := (.node 68971878272651105 12705 Phase17_1_t41 Phase17_1_t42)
def Phase17_1_t44 : Catalog := (.node 68969350934458949 12442 Phase17_1_t40 Phase17_1_t43)
def Phase17_1_t45 : Catalog := (.node 68953500272697112 12361 Phase17_1_t37 Phase17_1_t44)
def Phase17_1_t46 : Catalog := (.node 69113707372799730 12563 Phase17_1B48 Phase17_1B49)
def Phase17_1_t47 : Catalog := (.node 69118921372368408 12639 Phase17_1B50 Phase17_1B51)
def Phase17_1_t48 : Catalog := (.node 69118867245015051 12731 Phase17_1_t46 Phase17_1_t47)
def Phase17_1_t49 : Catalog := (.node 69118933330918254 11728 Phase17_1B52 Phase17_1B53)
def Phase17_1_t50 : Catalog := (.node 69119806172780301 12594 Phase17_1B54 Phase17_1B55)
def Phase17_1_t51 : Catalog := (.node 69119151206915565 12682 Phase17_1_t49 Phase17_1_t50)
def Phase17_1_t52 : Catalog := (.node 69118924145090737 12430 Phase17_1_t48 Phase17_1_t51)
def Phase17_1_t53 : Catalog := (.node 69520486972383807 12783 Phase17_1B56 Phase17_1B57)
def Phase17_1_t54 : Catalog := (.node 103344510130748367 12580 Phase17_1B58 Phase17_1B59)
def Phase17_1_t55 : Catalog := (.node 103320880044819031 12826 Phase17_1_t53 Phase17_1_t54)
def Phase17_1_t56 : Catalog := (.node 109060539772797150 12519 Phase17_1B60 Phase17_1B61)
def Phase17_1_t57 : Catalog := (.node 109078920658321890 12363 Phase17_1B62 Phase17_1B63)
def Phase17_1_t58 : Catalog := (.node 109078823333962509 12602 Phase17_1_t56 Phase17_1_t57)
def Phase17_1_t59 : Catalog := (.node 103391190934476454 12382 Phase17_1_t55 Phase17_1_t58)
def Phase17_1_t60 : Catalog := (.node 69166160658359151 12615 Phase17_1_t52 Phase17_1_t59)
def Phase17_1_t61 : Catalog := (.node 69097864930760976 12817 Phase17_1_t45 Phase17_1_t60)
def Phase17_1_t62 : Catalog := (.node 57474663872697034 12816 Phase17_1_t30 Phase17_1_t61)
def Phase17_1 : Catalog := Phase17_1_t62

end
end RectangleAudit.Double
