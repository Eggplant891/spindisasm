; ---------------------------------------------------------------------------
; Lava Powerhouse: rom_level_data_FG_tileset_lava_powerhouse
; FG tileset: tile count word, then SSC-compressed tile data.
; Shared by spinball.asm, spinball_eu.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------

rom_level_data_FG_tileset_lava_powerhouse:      dc.b   2                ; DATA XREF: ROM:000BFBE4↓o
                dc.b $52
                dc.b $B1
                dcb.b   1,0                    ; align 2
                dc.w $10F
                dc.b $12
                dc.b $F, $23, 1
                dc.l $1112500, $11252229, $122C00, $2B002227, $2F0020
                dc.l $35003301, $37003000, $35001142, $1470B43, $22213601
                dc.l $55005900, $5A00124C, $A705C01, $6C025B03, $75060122
                dc.l $323C00AB, $22338402, $12850131, $8D0133C4, $910A6D09
                dc.l $23AA018B, $AF0033, $1115449F, $44B603, $4383007C
                dc.l $13E00E2, $580031C6, $19F02CD, $233233, $D400D5, $B201DC
                dc.l $25806E5, $AC000F3, $89F01, $F8018F0B, $53910D0C
                dc.l $13BD0120, $1104BA00, $2515432D, $153717DB, $4461F57
                dc.l $13442310, $58133461, $1540126C, $19347813, $801F91
                dc.l $1D5D1270, $17A111AD, $13B60865, $1250B607, $B7137F11
                dc.l $D11545D9, $1155C611, $84DA002A, $10422C12, $7F12ED1A
                dc.l $3D120422, $161104E8, $1004202B, $10530920, $5D10680D
                dc.l $20401011, $21431521, $44009018, $2D662620, $46552920
                dc.l $452C2225, $21855534, $10553A20, $2F203B20, $34225454
                dc.l $39224921, $543E2143, $4E213547, $24A05B2F, $6C2F5221
                dc.l $1D221921, $46852166, $CA892046, $84216490, $208F2040
                dc.l $4769320, $39720, $666570, $202166A1, $21A520A1, $20240124
                dc.l $22034300, $AC41006E, $1001D3, $10712E, $24904520
                dc.l $9B20D121, $AE2154AD, $22702156, $2E12166, $E221E821
                dc.l $AA20EA21, $F020A921, $40F221FB, $23B12544, $580115
                dc.l $13231B20, $2113042, $C301630, $8301A30, $BC211F3F
                dc.l $8303B02, $35A40222, $3D164932, $46024132, $5546FE21
                dc.l $2613110, $65314469, $3180FF00, $6E305731, $44324033
                dc.l $3933BA21, $12408320, $5F008A35, $B9242F3F, $38354140
                dc.l $30051344, $14334, $44013306, $5400C131, $1C306D
                dc.l $5E101D8, $33BD22E1, $349430B9, $200110D0, $30EB30B7
                dc.l $30EF30C8, $30CD31B8, $20B03701, $DE320243, $83063232
                dc.l $19103548, $980A234E, $C2021217, $30CF0024, $4A311154
                dc.l $39418A30, $43414242, $4032214C, $3205424E, $31243421
                dc.l $D2211F27, $33232D24, $903F213D, $21392619, $45351911
                dc.l $80413480, $8C41DF10, $11319447, $FA25A74F, $B8460085
                dc.l $257F2103, $55205F30, $87407F30, $389335E, $31D04203
                dc.l $1F06BD42, $E7202615, $61ED2161, $55216187, $40E320D2
                dc.l $8C740, $CE00F640, $3AD01E1, $42CB00E6, $40E80551
                dc.l $452E142, $64F22064, $2056A617, $5000341B, $50290220
                dc.l $CD312004, $7B302751, $2B552A, $51255221, $5382350F
                dc.l $BCDEEDCB, $4956953A, $E143655F, $8152E123, $FD272403
                dc.l $43048D5F, $9E581308, $A9559400, $B25313B4, $525C3341
                dc.l $39AC01E0, $CF5C6518, $C315EB50, $23114311, $3400F750
                dc.l $B5224437, $59129718, $54429620, $3D1400C3, $14CF40CB
                dc.l $1FDC13C1, $5AC952B4, $4F6120, $5161F901, $58634F31
                dc.l $60613164, $60FA5001, $136A60BA, $504E62B5, $55900052
                dc.l $63723000, $81643150, $71318C60, $7B316760, $B4214031
                dc.l $5C329D, $61F33084, $30793245, $66001FF, $30005702
                dc.l $DD32B16A, $5703BD63, $ED055632, $1F519121, $9A615600
                dc.l $93603299, $61C86100, $2D535F00, $43F660, $10BE20FB
                dc.l $60803942, $46414841, $43450971, $55415046, $444153FE
                dc.l $610F205B, $60B2005F, $6053D800, $11112570, $2F70DA01
                dc.l $212D7037, $705D1101, $32901F43, $22764268, $4056705C
                dc.l $41E05121, $343971F3, $517B10E4, $1253ED11, $34168071
                dc.l $5475427D, $74847284, $712820EE, $21242262, $51228474
                dc.l $A222A722, $65A922AD, $7A4A7055, $53CE2131, $C271C021
                dc.l $33CC7007, $533100F8, $40D3702D, $708F6224, $430B662
                dc.l $3C404F41, $EA702433, $EE70AC00, $40EA71C6, $62E172FE
unk_65000:      dc.b $31 ; 1            ; DATA XREF: ROM:0000F620↑o
                dc.b 8, $32, $B0
                dc.b $50 ; P
                dc.b $12, $F8, 0
                dc.l $984BB
                dc.b $51 ; Q
                dc.b $12, $82, $54
                dc.l $6119811C, $113B6009, $30221331
                dc.b $12, $F6, $70
                dc.b 9
                dc.b $31 ; 1
                dc.b $2C, $82, $24
                dc.l $9333685, $E8D6122E, $133820EE, $F810EEEE, $434B4EDE
                dc.l $5081EB4C, $805380BE, $4B8043EE, $EDF1522B, $124C815D
                dc.l $80E94A81, $EF999434, $E9728199, $99EDCF44, $999E9E49
                dc.l $805E8099, $436DDE75, $80443E79, $80443D7D, $80168080
                dc.l $D9E92A11, $DD1E627F, $12938067, $9E349E7A, $8074809E
                dc.l $E37C806F, $EED3449E, $A78044DD, $2E62209B, $15FE31E4
                dc.l $72A06074, $30007331, $CC8310C9, $82C582C1, $825E1831
                dc.l $4C172C46, $4D62004D, $741B621C, $730F9F40, $32996260
                dc.l $C75188, $E561CE31, $B82121DC, $8339922E, $34ED46
                dc.l $41994413, $2A209913, $41034691, $5191C040, $C582429C
                dc.l $6C9F6B5A, $44D3AF9, $8612DE02, $32617E90, $7F40A99F
                dc.l $8BA91D7, $1812142, $D4707650, $C89FD992, $9CBD900B
                dc.l $51346996, $E59FF691, $230145BB, $44A075E7, $22A672EE
                dc.l $22A42600, $33501E52, $2C01EC60, $25A1433F, $91342DA1
                dc.l $512331A1, $408036A0, $239A023, $3CA10334, $41A133
                dc.l $A148A090, $6044A027, $A481027D, $324AA13B, $A360A237
                dc.l $A066A423, $26DA102, $71A138A0, $2EA1429F, $5B905595
                dc.l $199D883, $A1AF2600, $22A1F760, $34912D03, $9F63B6
                dc.l $21CA3103, $62CC51AC, $3DF5261, $720080A1, $54A08901
                dc.l $E5A3B101, $EDAEE953, $418402F8, $1255DA11, $68414D20
                dc.l $71442F20, $85410134, $21BFC561, $2E81A890, $4C325673
                dc.l $6F41C04D, $21794249, $B2086227, $20977044, $69208B80
                dc.l $BB735C41, $65BB5841, $55932059, $B02062B1, $39B68145
                dc.l $28BA9402, $255DB259, $B2940964, $1FB043A6, $B1356253
                dc.l $C3905480, $7FA11141, $8041A0B0, $91404140, $21813000
                dc.l $CDB14050, $D2B04451, $D820D9B2, $9F20E2BF, $ACF3BFDB
                dc.l $44BBBB0A, $C1B10EC0, $BC751211, $C14411C0, $B264B21A
                dc.l $C0F83790, $DC124C4, $CDD3BCCC, $DC6BD41C, $2EC03431
                dc.l $C1112C36, $C0591235, $C227C3DD, $DD58804D, $87808366
                dc.l $424F80A0, $904FC03F, $7053C111, $624FC11D, $6D8023C2
                dc.l $5FB09346, $878004FA, $9069C156, $6DC06B00, $71C01640
                dc.l $7580DBD2, $23798111, $B41EC023, $B26D0B83, $C2BC1189
                dc.l $C1BBB08E, $C1A263C0, $B00AC091, $C099C2CC, $31C1D145
                dc.l $1C45C0DC, $2DC0AAC0, $93C2009E, $C0D429C0, $AAC1CCA6
                dc.l $C0CBA6C1, $BD11A84A, $50BEC046, $C0CBB3C1, $BDCAC1DD
                dc.l $18CEC05A, $80D2C0EB, $BE47C0D7, $C0868047, $EDBBDCAA
                dc.l $C1CEC1E7, $C0DE7980, $8282819B, $79C0EFC0, $DAC0C9C2
                dc.l $E7C0CD89, $D98B80B2, $C1CC01D0, $A9C005D1, $CDE009D6
                dc.l $15C114D7, $C6C1FBC0, $DCCBDE0F, $DDCCBDEE, $22D05A80
                dc.l $2DD1E0C0, $E82BD0B5, $C02BD0EB, $2ED1DBEE, $9E5FDBCD
                dc.l $E9EBBD7D, $80BCFEC0, $BEBCDF2, $C0DBFEC1, $47D053D0
                dc.l $52D10058, $D360DF71, $DDB4C11C, $D183D3E4, $C08ADF6B
                dc.l $CCCB3DD1, $BC5151BD, $BCC6C02D, $B9FAC0DB, $C9ADD1D9
                dc.l $B1D7F6C0, $A1D99DD2, $C1DFD2D4, $8CD3CDBE, $D1CD00D6
                dc.l $C0E4D0BA, $D1E9D5B0, $D1ABD0A9, $D1A8D200, $93C107D0
                dc.l $1EFC9D1, $C9C193C2, $505024D0, $5DB44C1, $DBBCC033
                dc.l $D0505117, $E021E011, $EEE4C0F1, $D0D7D0BC, $E1C03AE0
                dc.l $4ED1045B, $D455D2CB, $52D143D0, $4FD0FFD0, $4EE01BDC
                dc.l $DB47D0CD, $CD51E01D, $E261EF40, $72E1B2C2, $B2C4DED1
                dc.l $26D0A4D0, $CDDCD101, $CD86E229, $D088E1A8, $C082D0FF
                dc.l $D22EC088, $C5C02AC0, $E1D0BDA0, $E0A7E044, $C0DE05EC
                dc.l $1ED1CD9D, $E0A9C2B6, $E2D8D0FD, $C280F9C3, $24E0E0C0
                dc.l $A1E04DD0, $A5E1CDE1, $DE2083D0, $8AE1BCE1, $81CF92CC
                dc.l $BBA1CFB2, $C6009BD2, $CAC1C1CD, $2BE0F5D1, $ADD1F5D0
                dc.l $8FE00035, $F081E1E1, $CE5E803B, $D023E1F8, $C4868180
                dc.l $FBE109C1, $E9307F32, $69FF7AF2, $29C12122, $9EC0DC85
                dc.l $F013E089, $F5BB85F1, $94F205BC, $99F1CBBE, $E103E1D9
                dc.l $E090E09B, $E0009FF1, $9CE0B9C2, $B2F1AAF1, $3DF1E7C1
                dc.l $D9C0122C, $D0ED5FC0, $C5F59928, $D0CFF1A2, $D022D4F3
                dc.l $ED5EF171, $F9BEB20B, $8C29B60, $B461F021, $C1BCB1C1
                dc.l $CB201BE0, $BC00FEF1, $A2F10A00, $60194E1, $A4F00E00
                dc.l $F0600AB, $C120D1B9, $C1240048, $F1290226, $1300200
                dc.l $23F03604, $C9F2DCF0, $420133E0, $470253E0, $D6F150
                dc.l $73D02FA, $F10401DF, $E08AF17C, $E0046B00, $FDF0CB63
                dc.l $F06D010C, $C1CBD0F5, $F20084E1, $86E0F4E3, $1C88902
                dc.l $1CF21402, $61C268FA, $BF8A09B7, $B053D090, $6650C400
                dc.l $9D65E1B0, $566530CC
                dc.b 1
byte_65555:     dc.b $BF                ; DATA XREF: ROM:0000FBA8↑o
word_65556:     dc.w $56                ; DATA XREF: ROM:00004A30↑o
                dc.b $20
                dc.b $DC, $21, $C2
                dc.b   1
                dc.b $D8, 0, $C7
                dc.l $9E6105, $4061E302, $26DF020F, $F9ED0ECA, $100CE01
                dc.l $6C301F0, $A1FEB0F, $2C1F0D1F, $121DF340, $D600667A
                dc.l $50643007, $A1681166, $43917013, $6654BE90, $66102369
                dc.l $119D7180, $5740B50A, $6129512, $4CA160A0, $F24101E0
                dc.l $2000A410, $7911A910, $1FB1F641, $8D448B42, $8B4000DC
                dc.l $220112D9, $2D502CD, $C61072, $11601100, $C701E801
                dc.l $D9B07010, $E1118841, $CB0E911, $F01441D3, $B3DCB3DD
                dc.l $B255500F, $F0AEC300, $99FF303F, $109F4F10, $FF00E0F1
unk_65600:      dc.b $2F ; /            ; DATA XREF: ROM:0000CB28↑o
                                        ; ROM:0000F414↑o
                dc.b $12, $E, $20
                dc.b $20
                dc.b $12, $85, $53
                dc.l $F619292F, $3A23DE47, $50134554, $31997142, $2502C100
                dc.l $524D2249, $224522B9, $22841F27, $A0127CF1, $2348A077
                dc.l $20457A21, $801FC1AE, $62C1AD35, $D1A0AA10, $3F803554
                dc.l $B2210952, $6D700120, $125E71C7, $B05A41F9, $6020BCB3
                dc.l $E1BE6641, $5842DF92, $459F11EC, $21030004, $882BD2AD
                dc.l $1B69D82, $694257B0
                dc.b $1B
                dc.b $66, $30
byte_65677:     dc.b $63                ; DATA XREF: ROM:00009780↑o
                dc.l $706620B3, $80C0407B, $B1282C34, $7F217E11, $206D1130
                dc.l $6FB15A70, $807C4247, $34675E4A, $B1C60061, $31775136
                dc.l $2B8B153, $6452ED41, $76525470, $65B35F32, $24BB254
                dc.l $7B3118B4, $3D713F40, $5AB270D0, $1196BC83, $A2316772
                dc.l $333D72AE, $3173C008, $FE83D960, $B9344196, $403CB0E7
                dc.l $50C330D4, $8FA0A591, $4176B046, $26816625, $F7544669
                dc.l $A6106694, $2445EB59, $42D23069, $BB302469
unk_65700:      dc.b $21 ; !            ; DATA XREF: ROM:0000F66C↑o
                dc.b 3, $14, $66
                dc.b $EB
                dc.b $34, $E9, $32
                dc.l $E531F833, $9982458F, $568CB7, $83698F7A, $8F8B8F0C
                dc.l $63A18FB2, $8CA00E70, $BF10A8B0, $14A2BA44, $61B04F60
                dc.l $20D701A2, $46974985, $96E10006, $20A1C344, $42AD4961
                dc.l $BA458240, $7952DD90, $51D94880, $6360F241, $DC73E162
                dc.l $F14E851E, $4F3F5509, $2506A5E3, $4256B8B0, $77543858
                dc.l $4F500165, $5251B1B0, $B0B00020, $4CA14D53, $B673085F
                dc.l $307EB05E, $50540615, $852D1C22, $1821503B, $120F210A
                dc.l $229350FF, $9651F0E3, $5A5950, $5565106, $65D71006
                dc.l $71518105, $D121F42A, $9D12C45F, $C99A51, $9E51, $621AB40
                dc.l $E6511723, $1D14FA5F, $B4A26914, $7DF19D11, $127AA000
                dc.l $13186200, $3791E37F, $F472B430, $2660B8A0, $19801060
                dc.l $C8FE7429, $82B46141, $BC61A190, $243204FD, $60933032
                dc.l $EE109491, $A01068A0, $37A10920, $60625E60, $2042A0C2
                dc.l $9041A0C3, $200130DD, $62FA2510, $623F2000, $3014611A
                dc.l $80203D61, $750C461, $BEA19862, $413AA0E8, $30005B60
                dc.l $D562D162, $39613860, $FB82B161, $EEA0A09F, $927BA0FA
                dc.l $11C26234, $61010830, $243B0231, $2A801330, $14F370D6
                dc.l $6140EA80, $26804D60, $AB300A70, $6671426D, $7280A731
                dc.l $C9715573, $1AB2ED42, $73600C30, $43B910FE, $A0EF1000
                dc.l $3346CA0, $20003B1, $E0802780, $79226A60, $2930DC46
                dc.l $C73020BF, $41AD9180, $A21C6187, $6032DB70, $7AB0003A
                dc.l $7138A088, $61117071, $2457A75C, $A31D5225, $457AB144
                dc.l $66107A72, $667561EF, $401806B2, $71B1AA11, $55137431
                dc.l $A1112C70, $D0AA11A0, $124171DE, $11024471, $240859
                dc.l $A6A1507F, $7004BE42, $F6613430, $AB72001F, $B02C31B4
                dc.l $721C707E, $412972C1, $74E39100, $CA769911, $D576EC87
                dc.l $E97FEF84, $39963592, $31922D, $90D31029, $93269160
                dc.l $25742B2E, $81136645, $52506C31, $50F440BF, $209C8088
                dc.l $3282914F, $D37010FE, $616C10E4, $4250804D, $31DB124F
                dc.l $5138550A, $9158603E, $700F267A, $81FF4077, $31005132
                dc.l $A3507E80, $AA8A81FF, $7E819992, $819F9681, $F0009A81
                dc.l $D0208284, $D2708A8F, $9B84918E, $ED5200F5, $5AD18EF0
                dc.l $8FBAA35F, $61B364A7, $60BC3520, $BF325761, $E060023F
                dc.l $133B4555, $C08F9290, $37910741, $51405BB1, $43FB9051
                dc.l $92450153, $57906E30, $5B9F6C91, $6951F460, $45300076
                dc.l $95C920A1, $34859376, $8059629A, $B0929500, $B3307961
                dc.l $9E92B364, $9721AE9F, $AC43225D, $AC465216, $A1566948
                dc.l $81947390, $54F28880, $96CA20E5, $94421069, $64E0CB20
                dc.l $EE91CC20, $20C15F22, $33366994, $8E90DF30, $22DB3042
                dc.l $EC9007A0, $1B2A0AA1, $BC0EA1CC, $12A1CC16, $A190F000
                dc.l $91213B70, $7BE21F01, $16F433A9, $A3043FA2, $23DA1B0
                dc.l $3BA11E01, $35AA6700, $B59A9502, $807C0148, $A063F17B
                dc.l $21FA073, $1AA1CC, $5113BE1, $1BDAE11E, $A0840089
                dc.l $A13AE103, $DCB092E0, $97A46E01, $70A3890A, $FFBA00BD
                dc.l $E1C0A0A8, $F0C4A096, $A28BA0CC, $A0CAA181, $B92A1D5
                dc.l $A0C7C0D9, $A299A6E5, $A61BE83B, $90A0D5, $F0DBF1A1
                dc.l $9D21BE13, $D9D9B0AF, $66A9DB9E, $71D9A6D9, $A77E28D0
                dc.l $B0BDEDED, $B0D932B1, $F79D9DEB, $690BC9D, $9E42192B
                dc.l $534007A0, $BD9E11A0, $46B006A1, $A5BD09A1, $2B05A201
                dc.l $A29D46A1, $E980B0E0, $64C1C3C0, $41E2F1C1, $54D071B1
                dc.l $1B62ADE0, $EEF39045, $A2BFD2CE, $9EE9C290, $7AD56540
                dc.l $48D040D0, $DC4BA045, $A2E92DD9, $C3A09E9D, $97C0E91D
                dc.l $B1A6B100, $1CB3A9AA, $5350A750, $70818332, $37524654
                dc.l $415555, $8291169D, $127152A7, $50D302AF, $5048C900
                dc.l $5B50E191, $304520C3, $B0216FC0, $80E39001, $C5778059
                dc.l $2090900E, $C0798113, $908F9121, $A2E4BFF5, $B635F5B1
                dc.l $B6103220, $6F610890, $42C128C0, $69614265, $61606300
                dc.l $666156C3, $F58C5472, $742157C8, $6C05C80, $4002C005
                dc.l $2082C1F0, $B0CA118A, $C1008EC1, $C094139C, $CFBBA400
                dc.l $B1FEC0B6, $C0900068, $8AB086F0, $E281CEC2, $C1EE002F
                dc.l $F081EE46, $F1C4F0CE, $C4D1F028, $D8C19C, $5FDDE990
                dc.l $BBFFE1C0, $BFE4C157, $FFFEEEEA, $C0E9EDC3, $EEC58000
                dc.l $F5C063B0, $4240BBC0, $31015CF0, $2D1BEF1, $11D92D00
                dc.l $1A402500, $DEC4A173, $A1ADC50C, $4A00FFC0, $D99EABB0
                dc.l $26D12BDF, $20820116, $B3457391, $A881CE60, $4ED1E260
                dc.l $9B61C00E, $81FC4452, $DD70DF81, $DF93C050, $FF8096D0
                dc.l $95D38BB1, $84DFDE52, $B5D58BB2, $60009AD2, $96CFABDC
                dc.l $D0DFF52B, $BD62E960, $AA31085D, $61278079, $61333861
                dc.l $96609262, $1180006D, $D321A23F, $721FC21A, $C0E16057
                dc.l $60B76002, $26611302, $E20E929F, $9513E0E6, $61299200
                dc.l $4EE12C92, $FB7302E1, $BC6164D0, $33E14491, $B344245
                dc.l $91467173, $76E27641, $2593DE56, $E33CCC23, $3CB7F023
                dc.l $3D0AF5C0, $33220133, $C7C094E0, $9AE2BAF1, $43445C8F
                dc.l $E035307D, $A06971CC, $5C420153, $B1E17D90, $F0607491
                dc.l $85416E30, $62540053, $50655220, $706D506D, $70B371B5
                dc.l $111E2200, $A2106A51, $68727A32, $D8B245D4, $B8430871
                dc.l $13702E, $E24491E5, $E2CFE0EB, $E15551F5, $620009F3
                dc.l $73109472, $58D105E1, $7E0B1E2, $5D330ACE, $E064EEE1
                dc.l $649B300B, $F1F1E2F1, $E7003683, $9A313581, $1F7056F0
                dc.l $CE314581, $3BF00035, $F11CF16A, $FF4CF3E9, $218861BB
                dc.l $60096500, $8FFFF564, $7FE11E91, $99290FF, $C1FF23C4
                dc.l $20819047, $C073817F, $C0E42100, $3351E5F7, $1265620
                dc.l $3352F5F6, $1DC2DDF0, $308E192, $88D9100B, $16F1021
                dc.l $57F016C0, $F9F55600, $2501F4F1, $57F02D00, $F3F17EF1
                dc.l $F5F259E2, $204A200F, $2430F04, $35EE121, $6D5015F2
                dc.l $40E2444D, $32640154, $F0320149, $21667D11, $CAC11F6
                dc.l $90011383, $182028A, $FF69110, $25624561, $FD9004E1
                dc.l $213E60B2, $30AA0028, $A96101E2, $1D833492, $C14592C1
                dc.l $91C20005, $122DC295, $CF6681A5, $5188C1DA, $10505101
                dc.l $60CCB1F4, $C2123F, $11FD0F0E, $1F1F1B15, $FF2D1255
                dc.l $F7C09FA4, $803710F9, $1AC3C10, $5FE00F63, $5B816564
                dc.l $30530086, $C0CAB451, $1AD58261, $128852D5, $F2D50240
                dc.l $C902B9E0, $5F51CD02, $811F70A2, $BCA3B082, $82A1BD3C
                dc.l $A1C199D4, $9650F3F0, $E296CA53, $8363C092, $30CEE172
                dc.l $91506300, $CA116F31, $CB105450, $C3E16100, $711216D1
                dc.l $208FE0C6, $C06BB00F, $D0D4C09E, $EE116D40, $181F4064
                dc.l $B01F40BB, $EF11008, $D0022068, $9EA04FA0, $521CE07
                dc.l $D1CCDB9D, $1143D9BD, $A2006D0, $17220120, $966B3001
                dc.l $65DC9077, $B0F07275, $F6F1E26D, $25C603C, $64716D31
                dc.l $69599535, $29218945, $AC77F855, $F2FBB0F4, $C0FF6222
                dc.l $F03F0999, $EFF00EEE, $6D20EF54, $18ACC6CF, $C0F81099
                dc.l $9D1FD083, $208A2F04, $1F842E80, $56197326, $824A74F5
                dc.l $DCBE0100
                dc.b $F9
                dc.b $42 ; B
                dc.b $F5
                dc.b $42 ; B
                dc.b $61 ; a
                dc.b $D0
                dc.b $B2
                dc.b $60 ; `
                dc.b $CD
                dc.b $29 ; )
                dc.b $C8
                dc.b $21 ; !
                dc.b $F7
                dc.b $90
                dc.b $CC
                dc.b $96
                dc.b $10
                dc.b $51 ; Q
                dc.b $85
                dc.b $D0
                dc.b $10
                dc.b $C1
                dc.b $12
                dc.b  $C
                dc.b $70 ; p
                dc.b $31 ; 1
                dc.b $F5
                dc.b $21 ; !
                dc.b $BC
                dc.b   1
                dc.b  $C
                dc.b $60 ; `
                dc.b $15
                dc.b $55 ; U
                dc.b $F8
                dc.b $21 ; !
                dc.b $53 ; S
                dc.b $84
                dc.b   0
                dc.b $11
                dc.b   2
                dc.b $30 ; 0
                dc.b  $D
                dc.b $80
                dc.b $A0
                dc.b   0
                dc.b   0
                dc.b   6
                dc.b $81
                dc.b $A6
                dc.b $91
                dc.b $3E ; >
                dc.b $60 ; `
                dc.b $46 ; F
                dc.b $61 ; a
                dc.b $12
                dc.b $32 ; 2
                dc.b $AC
                dc.b $61 ; a
                dc.b   7
                dc.b $F0
                dc.b $AA
                dc.b $70 ; p
                dc.b   4
                dc.b $EB
                dc.b $60 ; `
                dc.b $23 ; #
                dc.b $30 ; 0
                dc.b   3
                dc.b $40 ; @
                dc.b $80
                dc.b $80
                dc.b $70 ; p
                dc.b $2A ; *
                dc.b $31 ; 1
                dc.b $E0
                dc.b $71 ; q
                dc.b $1C
                dc.b $70 ; p
                dc.b   0
                dc.b $25 ; %
                dc.b $31 ; 1
                dc.b $F6
                dc.b $20
                dc.b $2F ; /
                dc.b $90
                dc.b $46 ; F
                dc.b $70 ; p
                dc.b $2A ; *
                dc.b $30 ; 0
                dc.b $C1
                dc.b $9F
                dc.b $D3
                dc.b $B8
                dc.b $DC
                dc.b $B5
                dc.b   0
                dc.b $AB
                dc.b $F1
                dc.b $E1
                dc.b $F1
                dc.b $F5
                dc.b $21 ; !
                dc.b $44 ; D
                dc.b $72 ; r
                dc.b $94
                dc.b $72 ; r
                dc.b $20
                dc.b $F2
                dc.b $88
                dc.b $F2
                dc.b $54 ; T
                dc.b $73 ; s
                dc.b   2
                dc.b $3B ; ;
                dc.b $93
                dc.b $46 ; F
                dc.b $8B
                dc.b $94
                dc.b $8C
                dc.b $36 ; 6
                dc.b $5D ; ]
                dc.b $E2
                dc.b $49 ; I
                dc.b $E2
                dc.b $B5
                dc.b $32 ; 2
                dc.b $B5
                dc.b $2A ; *
                dc.b   0
                dc.b $BC
                dc.b   2
                dc.b $25 ; %
                dc.b $C2
                dc.b $F8
                dc.b $21 ; !
                dc.b $2C ; ,
                dc.b $E0
                dc.b $2A ; *
                dc.b $E1
                dc.b $77 ; w
                dc.b $60 ; `
                dc.b $C7
                dc.b $21 ; !
                dc.b   2
                dc.b $31 ; 1
                dc.b $40 ; @
                dc.b $79 ; y
                dc.b $10
                dc.b $4B ; K
                dc.b $C0
                dc.b $46 ; F
                dc.b $10
                dc.b   9
                dc.b $30 ; 0
                dc.b $86
                dc.b $81
                dc.b $E5
                dc.b   0
                dc.b $52 ; R
                dc.b   5
                dc.b $30 ; 0
                dc.b   0
                dc.b $71 ; q
                dc.b $81
                dc.b $48 ; H
                dc.b $10
                dc.b $86
                dc.b $82
                dc.b $DE
                dc.b $11
                dc.b $AF
                dc.b $12
                dc.b $81
                dc.b $C0
                dc.b $A3
                dc.b $50 ; P
                dc.b $60 ; `
                dc.b $70 ; p
                dc.b $85
                dc.b $56 ; V
                dc.b $3D ; =
                dc.b $10
                dc.b   3
                dc.b $2F ; /
                dc.b $80
                dc.b $B3
                dc.b $51 ; Q
                dc.b $90
                dc.b $71 ; q
                dc.b $73 ; s
                dc.b $33 ; 3
                dc.b   3
                dc.b $44 ; D
                dc.b $BD
                dc.b   2
                dc.b $B5
                dc.b $32 ; 2
                dc.b $52 ; R
                dc.b $6E ; n
                dc.b $12
                dc.b $BA
                dc.b $31 ; 1
                dc.b $C1
                dc.b $32 ; 2
                dc.b $66 ; f
                dc.b $7A ; z
                dc.b $11
                dc.b $83
                dc.b $56 ; V
                dc.b $62 ; b
                dc.b  $D
                dc.b $30 ; 0
                dc.b $EF
                dc.b $30 ; 0
                dc.b $CB
                dc.b $30 ; 0
                dc.b $E5
                dc.b $30 ; 0
                dc.b $F4
                dc.b $21 ; !
                dc.b $45 ; E
                dc.b $51 ; Q
                dc.b $63 ; c
                dc.b  $A
                dc.b $40 ; @
                dc.b $F3
                dc.b $30 ; 0
                dc.b   2
                dc.b $31 ; 1
                dc.b $45 ; E
                dc.b   5
                dc.b $41 ; A
                dc.b   4
                dc.b $71 ; q
                dc.b $12
                dc.b $A8
                dc.b $F8
                dc.b $32 ; 2
                dc.b $B5
                dc.b $57 ; W
                dc.b   6
                dc.b $C1
                dc.b $31 ; 1
                dc.b  $B
                dc.b $C1
                dc.b $11
                dc.b $42 ; B
dword_66000:    dc.l $41110246          ; DATA XREF: ROM:0000F55C↑o
                                        ; ROM:000336E0↑o
                dc.b $41, $11
unk_66006:      dc.b $4A ; J            ; DATA XREF: ROM:off_18888↑o
                dc.b $41
                dc.l $8B6061E1, $52415B43, $31234853, $356C4E9D, $4522814F
                dc.l $92492332, $81282E70, $A34FB442, $64B94143, $2E70FFB0
                dc.l $82F03B, $C0337037, $C0BF61D8, $74AA35D6, $5A5A8D5D
                dc.l $F0965105, $FF74053, $3710A305, $331F10BF, $E0055923
                dc.l $55153A8, $55867F0, $215D2421, $51642158, $65055941
                dc.l $51551150, $71003310, $E1E00150, $1E26400F, $9FF345FD
                dc.l $4158504D, $50203840, $E552E152, $F240A0D1, $FFEC4174
                dc.l $23146912, $7B5F0F61, $1109BE81, $5950BB80, $80B582C1
                dc.l $822790C7, $30AE7013, $5A2154, $40EF01D, $540470
                dc.l $BF406531, $7F1ED5F3, $50FA0213, $801040CD, $5146D151
                dc.l $41141BF, $20466420, $2026CD00, $22FEDD50, $40220366
                dc.l $5222021B, $4663DBF0, $366447C0, $E6501030, $83066501
                dc.l $CF12C15E, $110E23C, $E2110641, $4130033A, $C14770DE
                dc.l $72D64FA4, $3B10AD32, $B53229E3, $FC210451, $62DE21FA
                dc.l $20005CC0, $DFE05E6F, $786220B0, $5DA08365, $42003BB
                dc.l $BEF2108A, $608F629E, $E02AA190, $64108465, $D5C18120
                dc.l $AD62EC9A, $E1AF616D, $B22659A3, $CCE082B0, $C26022C1
                dc.l $6FD26501, $2FEE19F, $40FF705D, $C0AFF2AC, $9FBD7200
                dc.l $94381FE0, $1980AA00, $19E01AE1, $11768771, $7C10EF
                dc.l $F8B0D5, $51EB3013, $8035C00F, $419ACE41, $6B80B2BB
                dc.l $BC09904B, $506BAE50, $D055BB33, $8261444A, $7A64C057
                dc.l $711BF0A5, $611BA05D, $A29961CC, $BE189A11, $62716871
                dc.l $CEBC5EA0, $94A02DA2, $407D7299, $12951116, $D1C9C038
                dc.l $6F05E7F1, $A272DC, $D4F440AE, $7DD1527E, $1FD4DCB0
                dc.l $7F00B57A, $E2D06451, $E3D169B0, $7800180, $92521849
                dc.l $50A2505E, $50333001, $50B10055, $50144211, $2082F95E
                dc.l $E0302886, $18804211, $358661, $16458274, $52F07150
                dc.l $84D28113, $800AFF63, $30027140, $65854A92, $738B5D82
                dc.l $805E50ED, $741F808B, $821083D4, $F0968140, $2A858140
                dc.l $FB71438D, $81449181, $A9800013, $806380AF, $819D81B5
                dc.l $801B801E, $C0918004, $E3F0BF83, $F96281C8, $819D80CD
                dc.l $81B88078, $BD81A6F1, $D8835599, $95596C4F, $264E3995
                dc.l $95471022, $1406641, $4A1004F6, $451156, $37F17BF3
                dc.l $CCE2E431, $EFF1102B, $3050501C, $410A8134, $9830981
                dc.l $9E5130F0, $413A901A, $914EF265, $62D9114B, $90B26100
                dc.l $34E4812F, $9059522E, $9159282D, $9299D0A7, $8053A681
                dc.l $54AA8154, $50D03150, $D7306F91, $B6819958, $909F9900
                dc.l $65923D91, $755F62A9, $319E819E, $18C07F91, $228133
                dc.l $917C906F, $50CC9036, $91E1D198, $51907526, $B392AF92
                dc.l $6B52F988, $717052F9, $10CED91, $3F70FA91, $498F0EAD
                dc.l $F99625AF, $2036A50D, $AF12AF23, $CDC27156, $D2096652
                dc.l $A625103, $82A13586, $A128913D, $C08EA180, $EC303DC1
                dc.l $96A169A2, $9E72FC32, $2E6235A2, $C6D125A5, $A57C3283
                dc.l $83308D50, $3007E90, $AFA0DF50, $96A08AC0, $93A04BD0
                dc.l $5C128007, $C0E1E003, $60350023, $60A67027, $600300D1
                dc.l $22E6292, $9D55005F, $1BF12, $BD2B0000, $1660D6A0
                dc.l $27B0E661, $D72013E1, $ADF12EE1, $29F3311, $17A4CBE
                dc.l $1D6241B6, $6DE16CE2, $F06CB597, $39A2011C, $C0466613
                dc.l $41234661, $85B281F3, $C1404695, $B6DDC200, $D9C4D7C2
                dc.l $D3C0CDC2, $C9C2C5C3, $B9B19D12, $857594, $1193129C
                dc.l $2325E3F5, $21B551EA, $5004A071, $E4B106E8, $BFF9BF0A
                dc.l $CF1BCF2C, $CE263D11, $66441C1, $1F41069E, $404ACF55
                dc.l $6C5D106, $72A1067D, $A1069F71, $806BCF78, $27651259
                dc.l $82675161, $518B842F, $A92C12F, $5E812FD9, $B4B033B9
                dc.l $5E3D01B4, $10E03F30, $A727F07A, $8A850043, $8DA71E71
                dc.l $23010E71, $DAE0D7C1, $1200D6C0, $DDC61DE3, $37E0ECC4
                dc.l $E5C0F4C2, $2F08419, $30DB20BB, $3FE08160, $D7C005D0
                dc.l $B1091156, $700BD2CC, $10D06370, $14D0C2B0, $71C17971
                dc.l $11D18862, $BBBDBB1F, $D0908C60, $2AD028D2, $22D1BC8C
                dc.l $6036D0DE, $1AA760CD, $A061CDE9, $41DF52D3, $9B610015
                dc.l $D1FE801E, $91FDF269, $43310169, $D1457128, $66D3DDA0
                dc.l $7BD0237E, $D10282D2, $2D700684, $D0522584, $D492D9D8
                dc.l $50E350FA, $51106EA0, $EA51CEA0, $EF5020F2, $51A4D0F7
                dc.l $5808F0AF, $A2A6EE31, $387B0F0, $31E2DF18, $4168AB50
                dc.l $75F66931, $66C4B023, $361ED0C4, $C9C01ED1, $1222D278
                dc.l $70A264CB, $BEF40DD0, $BB4032B3, $5064300B, $3605305F
                dc.l $D0306273, $97101BE1, $3C713B71, $888D1582, $674DE1B0
                dc.l $7F61F56A, $AA416421, $B0DDD139, $E066E056
                dc.b $71
byte_66555:     dc.b 3, $4D, $E2        ; DATA XREF: ROM:000034CC↑o
                                        ; ROM:0000CD4C↑o
                dc.b $44 ; D
                dc.b $E2, $44, $43
                dc.l $E242EDC0, $4EE23D72, $38E21050, $E1C12B9A, $E105D07F
                dc.l $62A3EFB4, $E76BBC4E, $9BE060BC, $C0C4E137, $E06616D0
                dc.l $AECCE2C0, $660CD3E3, $DC90B0CC, $E08C72E3, $EF8C16C7
                dc.l $E0FB0100, $CCD0A44, $C1CD48C1, $D5CC1C4, $E00EF560
                dc.l $C1289C80, $7E221EF2, $DC23F1DE, $26F0E710, $8B7602C
                dc.l $F0B7B10B, $BBB3907F, $9412AD63, $55F561, $A664FF75
                dc.l $FFFC643E, $30C580C9, $C0108FF2, $73B095F3, $D3A07ADF
                dc.l $66D0562, $7EAEF7, $56AA7A7A, $AA77FDA2, $B8352266
                dc.l $5CCF777
dword_66600:    dc.l $7333D9F0, $3AF3AAAA, $FDA4E6FF, $6677777A, $FF77666A
                                        ; DATA XREF: ROM:000315A8↑o
                                        ; ROM:00034E4C↑o
                dc.l $33AA55A7, $A77F88A7, $7AA33A86, $66DEF0EE, $BDF13A43
                dc.l $77070012, $4553F5A7, $5D41235D, $428A78A7, $A3BFA66A
                dc.l $A8A866A6, $2700AADF, $833A88A6, $A6DFF0A7, $77CFA677
                dc.l $4A6ACFC0
                dc.b $1D
                dc.b 1
word_66656:     dc.w $13A6              ; DATA XREF: ROM:0001E804↑o
                dc.l $FD663300, $8A8AA833, $8668C783
                dc.b $8A
                dc.b $6A
word_66666:     dc.w $FDF0              ; DATA XREF: ROM:0001EC1C↑o
                                        ; ROM:0002033C↑o
                dc.b $34 ; 4
                dc.b   0
                dc.b $33 ; 3
                dc.b   0
                dc.b $AA
                dc.b $33 ; 3
                dc.b $EB
                dc.b $78 ; x
                dc.b $A3
                dc.b   2
                dc.b   0
                dc.b $A8
                dc.b $BE
                dc.b $F0
                dc.b $7A ; z
                dc.b $67 ; g
                dc.b $A7
                dc.b $E1
                dc.b $73 ; s
                dc.b $5A ; Z
                dc.b $45 ; E
                dc.b $67 ; g
                dc.b  $F
                dc.b $78 ; x
                dc.b   6
                dc.b $2B ; +
                dc.b   0
                dc.b $88
                dc.b $31 ; 1
                dc.b $3A ; :
                dc.b $FA
                dc.b $32 ; 2
                dc.b   0
                dc.b $11
                dc.b  $B
                dc.b   0
                dc.b $A3
                dc.b $11
                dc.b $1A
                dc.b $AA
                dc.b $A1
                dc.b $7A ; z
                dc.b $8C
                dc.b   3
                dc.b $18
                dc.b $92
                dc.b   2
                dc.b $88
                dc.b $81
                dc.b $11
                dc.b $17
                dc.b $9A
                dc.b   1
                dc.b $EE
                dc.b $F9
                dc.b $F0
                dc.b $77 ; w
                dc.b $AA
                dc.b $13
                dc.b $A2
                dc.b   3
                dc.b $66 ; f
                dc.b $A3
                dc.b $13
                dc.b $5C ; \
                dc.b $44 ; D
                dc.b   0
                dc.b $87
                dc.b   0
                dc.b $38 ; 8
                dc.b $88
                dc.b $8A
                dc.b $B1
                dc.b   1
                dc.b $86
                dc.b $90
                dc.b   0
                dc.b $BB
                dc.b $A6
                dc.b $88
                dc.b $8C
                dc.b   1
                dc.b $AA
                dc.b $17
                dc.b $78 ; x
                dc.b $9F
                dc.b   0
                dc.b $18
                dc.b $2E ; .
                dc.b $C2
                dc.b   1
                dc.b $17
                dc.b $77 ; w
                dc.b $71 ; q
                dc.b $C8
                dc.b   0
                dc.b $87
                dc.b $CB
                dc.b   0
                dc.b $91
                dc.b   0
                dc.b   4
                dc.b $CF
                dc.b   6
                dc.b $8F
                dc.b   1
                dc.b $8A
                dc.b $97
                dc.b   0
                dc.b $BD
                dc.b   2
                dc.b $E1
                dc.b   4
                dc.b $AB
                dc.b   0
                dc.b $E5
                dc.b   4
                dc.b $A5
                dc.b $A3
                dc.b $E4
                dc.b   2
                dc.b $A6
                dc.b $B9
                dc.b   1
                dc.b $E4
                dc.b   3
                dc.b $D1
                dc.b $EE
                dc.b $C0
                dc.b $12
                dc.b $35 ; 5
                dc.b $DD
                dc.b $7E ; ~
                dc.b   1
                dc.b $DD
                dc.b   1
                dc.b $11
                dc.b $DE
                dc.b $ED
                dc.b   7
                dc.b $10
                dc.b $8F
                dc.b $60 ; `
                dc.b $68 ; h
                dc.b  $A
                dc.b $10
                dc.b $B3
                dc.b $60 ; `
                dc.b  $E
                dc.b $10
                dc.b $EC
                dc.b $FB
                dc.b $10
                dc.b $D1
                dc.b $ED
                dc.b  $C
                dc.b $20
                dc.b $21 ; !
                dc.b $DB
                dc.b $79 ; y
                dc.b   6
                dc.b $37 ; 7
                dc.b $B0
                dc.b $30 ; 0
                dc.b $B1
                dc.b $2D ; -
                dc.b $10
                dc.b $2A ; *
                dc.b $1E
                dc.b $30 ; 0
                dc.b $E3
                dc.b   1
                dc.b $BC
                dc.b $54 ; T
                dc.b   0
                dc.b $CA
                dc.b $20
                dc.b $CD
                dc.b $D9
                dc.b $92
                dc.b $1C
                dc.b $F4
                dc.b $10
                dc.b $99
                dc.b $20
                dc.b $C5
                dc.b   0
                dc.b $DF
                dc.b   0
                dc.b $9D
                dc.b   2
                dc.b $41 ; A
                dc.b $13
                dc.b $CA
                dc.b   2
                dc.b $77 ; w
                dc.b $8F
                dc.b   0
                dc.b $89
                dc.b   2
                dc.b   0
                dc.b $85
                dc.b   2
                dc.b $52 ; R
                dc.b   1
                dc.b $52 ; R
                dc.b $40 ; @
                dc.b $DD
                dc.b   0
                dc.b $E8
                dc.b   0
                dc.b $99
                dc.b   0
                dc.b $64 ; d
                dc.b $10
                dc.b $9D
                dc.b   0
                dc.b  $C
                dc.b $BC
                dc.b   0
                dc.b $6A ; j
                dc.b $13
                dc.b $77 ; w
                dc.b $88
                dc.b $2F ; /
                dc.b $10
                dc.b $A1
                dc.b   0
                dc.b $75 ; u
                dc.b $10
                dc.b $35 ; 5
                dc.b   0
                dc.b $FC
                dc.b $79 ; y
                dc.b $10
                dc.b $BF
                dc.b $F0
                dc.b $9E
                dc.b $DC
                dc.b $DD
                dc.b $B0
                dc.b $9E
                dc.b $DB
                dc.b $10
                dc.b $97
                dc.b $E0
                dc.b $85
                dc.b $10
                dc.b $5B ; [
                dc.b $A0
                dc.b $89
                dc.b $1A
                dc.b $ED
                dc.b $4D ; M
                dc.b $F1
                dc.b $11
                dc.b $E0
                dc.b $3A ; :
                dc.b $F1
                dc.b $94
                dc.b $3E ; >
                dc.b $11
                dc.b $7D ; }
                dc.b $70 ; p
                dc.b $D9
                dc.b $A4
                dc.b $11
                dc.b $CD
                dc.b $A4
                dc.b $10
                dc.b $2A ; *
                dc.b $F0
                dc.b $D9
                dc.b $9E
                dc.b $50 ; P
                dc.b $F0
                dc.b $ED
                dc.b $CD
                dc.b $BD
                dc.b $E9
                dc.b $81
                dc.b $10
                dc.b $B5
                dc.b $12
                dc.b $BE
                dc.b $FE
                dc.b $B6
                dc.b $11
                dc.b $90
                dc.b $3A ; :
                dc.b $A3
                dc.b $22 ; "
                dc.b $99
                dc.b  $A
                dc.b $AA
                dc.b $5B ; [
                dc.b $22 ; "
                dc.b $9D
                dc.b $C6
                dc.b $10
                dc.b $32 ; 2
                dc.b $DD
                dc.b $CA
                dc.b $10
                dc.b $31 ; 1
                dc.b $CD
                dc.b $13
                dc.b $7F ; 
                dc.b   6
                dc.b $A8
                dc.b $A3
                dc.b $D0
                dc.b  $A
                dc.b $A8
                dc.b $83
                dc.b $2E ; .
                dc.b $C0
                dc.b $86
                dc.b $D7
                dc.b $10
                dc.b $22 ; "
                dc.b $28 ; (
                dc.b $5E ; ^
                dc.b $10
                dc.b $E1
                dc.b $10
                dc.b $45 ; E
                dc.b   0
                dc.b $E5
                dc.b $10
                dc.b $78 ; x
                dc.b $6E ; n
                dc.b $B4
                dc.b   0
                dc.b $27 ; '
                dc.b $77 ; w
                dc.b $78 ; x
                dc.b $4C ; L
                dc.b $10
                dc.b $37 ; 7
                dc.b $7A ; z
                dc.b $4C ; L
                dc.b $11
                dc.b $57 ; W
                dc.b $6A ; j
                dc.b   1
                dc.b $1A
                dc.b  $E
                dc.b   0
                dc.b   0
                dc.b $CA
                dc.b $10
                dc.b $AA
                dc.b $BD
                dc.b $12
                dc.b $B0
                dc.b   1
                dc.b $2F ; /
                dc.b $12
                dc.b $29 ; )
                dc.b $ED
                dc.b   4
                dc.b $FB
                dc.b   1
                dc.b $38 ; 8
                dc.b $8A
                dc.b $F8
                dc.b   0
                dc.b $38 ; 8
                dc.b $27 ; '
                dc.b $83
                dc.b $88
                dc.b $13
                dc.b $82
                dc.b   0
                dc.b $30 ; 0
                dc.b $20
                dc.b $AA
                dc.b $AB
                dc.b   1
                dc.b $A3
                dc.b   0
                dc.b $23 ; #
                dc.b $AA
                dc.b $1A
                dc.b $7B ; {
                dc.b $10
                dc.b $73 ; s
                dc.b $10
                dc.b $41 ; A
                dc.b $20
                dc.b $AA
                dc.b $42 ; B
                dc.b $20
                dc.b $5A ; Z
                dc.b $10
                dc.b $DD
                dc.b $88
                dc.b  $B
                dc.b   0
                dc.b $77 ; w
                dc.b $8A
                dc.b $3A ; :
                dc.b $35 ; 5
                dc.b   0
                dc.b $A7
                dc.b $3A ; :
                dc.b $18
                dc.b $FA
                dc.b $F0
                dc.b $3E ; >
                dc.b $20
                dc.b $54 ; T
                dc.b $22 ; "
                dc.b $AA
                dc.b $6A ; j
                dc.b $5B ; [
                dc.b   0
                dc.b $4B ; K
                dc.b $20
                dc.b $FE
                dc.b   1
                dc.b $6E ; n
                dc.b $A4
                dc.b   0
                dc.b $88
                dc.b $A8
                dc.b $8A
                dc.b $65 ; e
                dc.b $20
                dc.b $66 ; f
                dc.b $83
                dc.b $31 ; 1
                dc.b $22 ; "
                dc.b $A0
                dc.b $58 ; X
                dc.b $10
                dc.b $F3
                dc.b   1
                dc.b $55 ; U
                dc.b $10
                dc.b $F8
                dc.b   7
                dc.b $32 ; 2
                dc.b   1
                dc.b $AA
                dc.b $32 ; 2
                dc.b $21 ; !
                dc.b $8A
                dc.b $10
                dc.b $66 ; f
                dc.b $20
                dc.b $86
                dc.b $21 ; !
                dc.b $83
                dc.b $21 ; !
                dc.b $50 ; P
                dc.b   2
                dc.b $A6
                dc.b $3E ; >
                dc.b $21 ; !
                dc.b $33 ; 3
                dc.b   2
                dc.b $5E ; ^
                dc.b $20
                dc.b $28 ; (
                dc.b $4F ; O
                dc.b   0
                dc.b $63 ; c
                dc.b $B2
                dc.b $A1
                dc.b $2C ; ,
                dc.b $43 ; C
                dc.b $B0
                dc.b $23 ; #
                dc.b $54 ; T
                dc.b $B6
                dc.b $21 ; !
                dc.b $B0
                dc.b $F0
                dc.b   0
                dc.b $B3
                dc.b $20
                dc.b $7D ; }
                dc.b $A2
                dc.b $44 ; D
                dc.b $C1
                dc.b $34 ; 4
                dc.b $70 ; p
                dc.b $60 ; `
                dc.b $C1
                dc.b $FF
                dc.b $D2
byte_66855:     dc.b $2F, $C0, $8E      ; DATA XREF: ROM:00012E3C↑o
                                        ; ROM:00012EB4↑o ...
unk_66858:      dc.b $40 ; @            ; DATA XREF: ROM:00012E78↑o
                dc.b $D1, $B0, $DD
                dc.b $30 ; 0
                dc.b $3C, $E0, $D1
                dc.b $20
                dc.b $40, $9A, $E0
                dc.b $66 ; f
                dc.b $62, $46, $6E
                dc.b $E0
                dc.b $36, $65, $E1
                dc.b $20
                dc.b $AA, $D0, 9
                dc.l $D0B3E821, $1B09CB0, $E121F121, $6FC0BDE0, $6050E921
                dc.b 0, $5D
word_66886:     dc.w $F61D              ; DATA XREF: ROM:0001A13C↑o
                dc.l $F248C1C4, $241236B9, $5565ABB5, $51502261, $18402661
                dc.l $21624302, $61410661, $1420A6F, $1B64AA51, $DC30BF40
                dc.l $14B1673F, $807833CD, $DB71C4F4, $201733AE, $D02DC836
                dc.l $A431CD, $22AB3103, $E0B030D1, $20B434A7, $30A8BC30
                dc.l $62E1C131, $63B23142, $BA313020, $B630E350, $BE301F40
                dc.l $C63062D8, $31093200, $8B379039, $9738CE31, $CC20A3D1
                dc.l $D6310840, $DB30C8, $20D25276, $A1A3D10C, $33A13DC4
                dc.l $3088B230, $A40DA20, $42354137, $30D53020, $E4108
                dc.l $331E3274, $614F4F08, $482E30FB, $30141A40, $3BC2040D
                dc.l $31043840, $7263EDC1, $92071B1, $75B13165, $B446B970
                dc.l $2EA6000, $ECC0854F, $9649E135, $A8A2B0A2, $2271CFA0
                dc.l $40D1447D, $D0D941CD, $A2E0426B, $4135EBA5, $40B8A2ED
                dc.l $EE96E181, $61CAB0F6, $200B8B60, $F5DD8B70, $D04FF0DD
                dc.l $888BB51, $9067107D, $E10E52CD
                dc.b $39
byte_66999:     dc.b $D5, $E9, $AA      ; DATA XREF: ROM:00017284↑o
                dc.b $B1, $FE
unk_6699E:      dc.b $AC                ; DATA XREF: ROM:000171D0↑o
                dc.b $90
                dc.l $CE99D88, $80C9DCA6, $482009CB, $51E1CFB3, $9C51E19D
                dc.l $C2FDE1DC, $4A514552, $415285C2, $CC90838A, $A7615443
                dc.l $2057D01B, $5032F090, $C61851E9, $993ED140, $D06E717A
                dc.l $A8C90980, $533D51CC, $39501F20, $90FED, $DB999E83
                dc.l $10111096, $107F506C, $C3E06D32, $6996A35F, $2146B651
                dc.l $3C61E063, $303643CB, $CCCF300D, $E06B643C, $D3E063D6
                dc.l $E0B063C3, $B1114009, $E0C4A0CB, $5000CA50, $C3E0CA51
                dc.l $D002F0E2, $5FF35A9F, $E020F251, $20BC2096, $11DBE00A
                dc.l $F1831035, $50DD4E51, $1F108006, $F121F116, $605E51E0
                dc.l $E2F8912E, $6F00008A, $111A609A, $11135037, $E01F604A
                dc.l $641D6488, $53EC41E3, $BF61DCBD, $6125F0A6, $B0CD01CD
                dc.l $71600056, $94E315E1, $33E20DE1, $9C5002D7, $5063DF50
                dc.l $8FB0E160, $8FB1A16F, $833780BC, $A2D8D061, $E1C162B2
                dc.l $D0C760DD, $D22494C2, $31C66160, $CE6130DE, $D0113200
                dc.l $124BE92, $BA6198B0, $D9D0EC61, $D1605FE2, $EA61B0
                dc.l $31D961D2, $21014464, $414CC111, $4240C0D2, $15F2DF33
                dc.l $F36001F0, $C26060FA, $612140EF, $60247022, $700E7035
                dc.l $ABD19F62, $A1561972, $E264CC41, $EB635673, $440300B1
                dc.l $C7114316, $7561FF5E, $76CA220E, $728A7A00, $86721246
                dc.l $667FCBDB, $B892C472, $4D82F391, $2780C6, $71EC9189
                dc.l $8295C16E, $90C3A0D7, $70000381, $F8195C2, $8582F276
                dc.l $A9A268B1, $64B2A1EE, $AE217B50, $BB201A10, $E41080BE
                dc.l $4A1380EB, $B2104333, $F00E8099, $D807533, $9550ED24
                dc.l $8099E343, $77506FD3, $439E9DA7, $40DD33BF, $20100482
                dc.l $B122A142, $A1411041, $80D5C049, $80003AB0, $4D84D1C0
                dc.l $4584A340, $15904330, $D9A2000D, $91D8A1CB, $F373836C
                dc.l $826C82D9, $4140C150, $838F9489, $A28FB06A, $14B4013
                dc.l $80806102, $DB41C380, $C88081D1, $13578D0, $8CA804F
                dc.l $9081D156, $7DD01A90, $E17EE27F, $9EC1F6, $818CC34D
                dc.l $A2CC7201, $A289C2BE, $A5889150, $19963E65, $DC9A1295
                dc.l $617261CB, $8A9B176, $6042919D, $A5B11180, $77609810
                dc.l $287B6271, $600291CC, $FD82BB61, $B11FE051, $46649161
                dc.l $90699933, $BEE1224A, $51A8C042, $243F3E31, $E6281CE
                dc.l $9AA13C54, $3DFF1691, $EC52519E, $B19199B5, $91ADC9B9
                dc.l $90BB3CAC, $10E9C250, $CE879954, $3BA7109A, $90B5109E
                dc.l $903B55DE, $9991BDF6, $D13BBC76, $10261282, $2D1023ED
                dc.l $9EFD7343, $B1FD730B, $A20552CA, $203312A0, $A9C22C39
                dc.l $80420AE0, $12293F1, $22A1D9C0, $371021A6, $21A8C1C0
                dc.l $B44693F, $10440041, $18346A1, $41A36C42, $A93DA213
                dc.l $1263A012, $4167A1C1, $246BA175, $D02CA2D0, $8036A102
                dc.l $126061B2, $ADF081AF, $92A1C5F2, $44563F10, $23021193
                dc.l $B12CB0A4, $A03166A0, $BF600083, $B0A7C0AA, $A0E9613C
                dc.l $B2B0A18A, $F19EA108, $9DA09BA2, $CF6023CD, $A159B39A
                dc.l $455DA214, $AF8FD2D4, $9B291E9, $10612C50, $B69290BE
                dc.l $9121809B, $502980ED, $84101A80, $C0005AF0, $935015B0
                dc.l $4394E7AF, $366959F4, $19500009, $51286192, $E2ADE23C
                dc.l $E354E33D, $B21E20C6, $2AD0DE9C, $C7904A60, $CB90CCBC
                dc.l $A53A0BB, $1510E9AD, $107B502D, $F24D61E9, $DDA1100E
                dc.l $603B34D0, $BC43BBDB, $BABBDF90, $AAB0DA90, $ABB0C0D5
                dc.l $9160803A, $319D912D, $E08DE1BA, $AB88A5B0, $2CBF2A95
                dc.l $CD125132, $D19D10AB, $A0F51AA, $CBB1BACE, $B06090DF
                dc.l $F1ED20E8, $20514FB3, $EAAC077D, $6580A080, $DF08080A
                dc.l $A00A5D20, $A8300E53, $207A4307, $77109FB0, $3E209AB0
                dc.l $AB0AA79E, $B1AA99B1, $A613130, $908C205A, $855041
                dc.l $2188A101, $A102880D, $875D21A8, $87EB105E, $21EF10E0
                dc.l $F300E8B8, $FC20D9D1, $F3D15070, $4630C030, $70D10460
                dc.l $815FC654, $68C1A8A0, $6AC06FC1, $3BA0D88C, $9076C17F
                dc.l $A10075A7, $70575707, $50057587, $C085C05C, $C081C28F
                dc.l $C04089C2, $85C281C2, $80819ED0, $86C055A7, $C000A5C0
                dc.l $6CC1A2C2, $94C0A4C1, $A5C2A1C2, $90810B56, $56BAC065
                dc.l $C7C0C5C0, $BFC4CFC0, $C9C2C5, $C2C1C25F, $6CD39041
                dc.l $B1F0CF45, $B0EC9261, $7550CC0B, $3350990C, $DE8A2D80
                dc.l $BD1D8099, $79B55CF3, $FA4B7074, $31D1EFB2, $AF2B1AA
                dc.l $A07A28C1, $49879621, $8A208A3D, $C18C2187, $402040E7
                dc.l $103E214B, $D24DD09D, $20ADF204, $65C20061, $D17CC06B
                dc.l $D287A07C, $C174D253, $C07DC201, $44D78081, $D46BD66A
                dc.l $C192D09B, $B096D036, $18A04454, $B9D04453, $B5D01EA0
                dc.l $1510A5D0, $32A8D922, $B4D79AA2, $9AA21049, $A271C1C4
                dc.l $D261E166, $E040CE81, $B5A12145, $84E64191, $1AD1EEDC
                dc.l $BE5AF58D, $E2023D91, $B016D00F, $B07EB108, $E34EE45B
                dc.l $B4A8DA50, $DAE03DB3, $B7D910D, $1750BB9B, $EE09060
                dc.l $BEEB3990, $3AE5DD00, $42E07FB0, $46E67A60, $E9D257E3
                dc.l $39B259E2, $50EE2046, $B059E32E, $E20CC7E0, $BB32E002
                dc.l $8AE0BD86, $1079E26F, $B029801F, $10A112B0, $6FB18D62
                dc.l $3AE038E0, $B99B44E0, $C9119C4C, $E09AE179, $E2CCA2E0
                dc.l $3CE0A6E6, $208D603D, $91B6E45D, $E39AE1EE, $C2E023E0
                dc.l $C6E60D, $1054FB15, $7219F274, $C012A1A7, $C000E630
                dc.l $EEE26680, $B8C2DCC6, $EFE69A71, $DCD1A00E, $F40CF1EE
                dc.l $E20EF335, $D208F7B1, $894A29F1, $9B26F1BF, $F6A134F1
                dc.l $8B029101, $9BF38033, $F040F037, $F0E4803B, $F048F002
                dc.l $3FF0FF42, $F150F28A, $5057F036, $F08D5000, $ECAA58B2
                dc.l $4CB2BCE1, $155041B3, $60907350, $2E487, $F761E233
                dc.l $E071E01B, $505EF05E, $D1A98846, $B069500C, $A2F10D53
                dc.l $9090150E, $78B0E9AD, $F1DE1260, $AD0FD50, $47B26F
                dc.l $F055D025, $C0C1F29D, $F299F280, $F1210977, $50258021
                dc.l $E37261DE, $5EE1E1FF, $F2F9BF, $F0146027, $503B902B
                dc.l $504950AF, $F0004D50, $ED05150, $E000700, $3B500300
                dc.l $3F5000D2, $F174F121, $68F5151, $901C6113, $61309300
                dc.l $1CE28EF1, $50908B61, $41046BF1, $8710A5F0, $D0B00E
                dc.l $52580383, $B063E1BA, $F0DEF062, $11007B0, $8D073E0
                dc.l $4400C043, $1750691, $F2003F90, $600069EA, $910B4EB2
                dc.l $906173F0, $3010040, $51A9037E, $5066E1D2, $518F6185
                dc.l $70000, $759151B5, $50B6AF91, $36016801, $90508E02
                dc.l $84E20E60, $FBBB9A11, $4BBFA898, $B3E1BC00, $2510C101
                dc.l $22102512, $3102B10, $47003610, $800211C3, $126107A
                dc.l $B184E0EB, $D17DB1DE, $491288, $1501277, $6113526B
                dc.l $81E2D6, $E4002D80, $691F7A11, $73611450, $C2B25911
                dc.l $A9118064, $8910A0, $E0851191, $13E6D12A, $E1992076
                dc.l $B1A417EC, $D24113AE, $155589E0, $77800EC2, $11059909
                dc.l $8CC09FA0, $BB91D870, $2C91099, $F8E0CA10, $C41321DF
                dc.l $E6927F42, $F5119F, $40F512B7, $8A7F9257, $801124BF
                dc.l $41AA5780, $41FC1014, $D9A21B5E, $31CC6623, $20BDCC27
                dc.l $20479011, $BE4E900D
                dc.l $110DE0DD, $1D4E9095, $F01E20A3, $40E8BE42, $26214221
                dc.l $1C4D211D, $1125C2E, $20552041, $BC115620, $BC81B0C0
                dc.l $1A006220, $7F00AAF0, $7100C1B0, $C00E0069, $20BF90BB
                dc.l $E2752641, $21FA1082, $265980DA, $1A4003C0, $21044437
                dc.l $7002AA60, $90208E21, $82405F20, $A123A221, $A421AEAB
                dc.l $2132221C, $A92032B4, $222B00B1, $20944075, $27546373
                dc.l $208B1017, $503A20E8, $9B501D81, $D822D0BD, $22D131A3
                dc.l $D732D121, $E72333E9, $2032A316, $382032A2, $F52021F8
                dc.l $20F12172, $B0D7EEEB, $BCBE1121, $13122BD, $4C0B30BB
                dc.l $20DEEABF, $200E3033, $B22037CD, $A3341130, $DDB1F620
                dc.l $6620BF11, $31DC99C1, $216010D1, $49116AE1, $3032016A
                dc.l $E23932A2, $A740F122, $F3204230, $453231A2, $A43416F2
                dc.l $21A421AB, $40A3FA20, $BE20A5A1, $1323936, $653F3A35
                dc.l $1D205E30, $80320925, $8F3F64, $7B3057, $9078F029
                dc.l $30A7302D, $30906F3F, $BC3FCD39, $10E2C092, $F2E132CD
                dc.l $D686E0DB, $DDD010D, $9EE10CD9, $499078, $38024F3C
                dc.l $395F1AC, $30FE02B5, $F0203F30, $22424861, $10621A45
                dc.l $D993795, $F1006B02, $D5354F47, $22417B35, $5BE3004F
                dc.l $597640AE, $208C2081, $4048209F, $21AD2020, $5120008D
                dc.l $448B4186, $42824175, $C19ED094, $A1CDD000, $A64069C1
                dc.l $7186B747, $61D2C042, $96D093A2, $4CA40A2, $4155A3A0
                dc.l $6A1D541, $380A3A1, $28FF0CE, $E141EDF0, $951044B2
                dc.l $E4406C60, $40F04555, $20F94393, $40ACA0EB, $90235121
                dc.l $A523B8A2, $104D2114, $54431653, $1B408AF5, $8FE16503
                dc.l $9D527E22, $5954E084, $F201B122, $557E514B, $1A90035
                dc.l $52355214, $13010E3E, $513E5061, $50655367, $525E5343
                dc.l $CA05063A, $7163C060, $18738752, $8352F809, $56D120DB
                dc.l $608E1160, $27E0CDA9, $51C0E001, $A631742C, $C35F32BA
                dc.l $5F51CCDB, $87B00ECB, $D3E128E1, $DD21A111, $AECCF155
                dc.l $D520AAEA, $2AA00C50, $233ABB13, $10056012, $10330A61
                dc.l $3A15230B, $602A0C51, $2A5E20D9, $D0136049, $12300F
                dc.l $31227691, $C9D13433, $80002C61, $2E604630, $3361EF20
                dc.l $48313960, $16608283, $40131821, $1E61F814, $F2157946
                dc.l $320AF720, $A35E3132, $8B408331, $4222716F, $933D5E
                dc.l $E32F9187, $E0DC019C, $E354E85E, $4F208F68, $494EA968
                dc.l $B08F4420, $35E8092, $200B3221, $3B6122C1, $64D320CD
                dc.l $6ED96300, $2643227F, $6BF33573, $E302C701, $21073E0
                dc.l $42B901C0, $B901B450, $4E72B253, $CBCF202, $141BDC79
                dc.l $910C7E85, $AF92ABD5, $D035C0FB, $A003A171, $31AAA603
                dc.l $327C5FD0, $AEA0AAA3, $3122AAB3, $A0A92258, $30EE90A3
                dc.l $39A022DD, $80B600CD, $D2AC42AC, $416E81D5, $D15DC0D3
                dc.l $71C3411C, $66A0CD41, $52253269, $C0A3D0DB, $70009CD0
                dc.l $E671E9E0, $18A1A3D1, $6060B9A1, $F67102BD, $A2344CC1
                dc.l $90510A8F, $7C436F62, $D3A05488, $30DDA110, $D64131D6
                dc.l $41437FA2, $83886E5, $1F5E6131, $181A7D1, $B5D0F671
                dc.l $E1555581, $ED736181, $E9735253, $10B8DE80, $6A80D780
                dc.l $55426679, $80545255, $82528A92, $5A815520, $2000D7D1
                dc.l $5CD1C19F, $40456651, $58C16354, $C1056594, $21559B80
                dc.l $69D09281, $A680BEA2, $C04CC4FE, $74D17299, $80C6D09D
                dc.l $90622600, $52C0CB80, $58C0CBA0, $D9D05AC1, $DFD08451
                dc.l $13356698, $20879464, $E6828E91, $E0820566, $929166E9
                dc.l $81F980A4, $80C78098, $20600190, $98D0D370, $FA800991
                dc.l $30460191, $24835006, $90030992, $1190645A, $C0039014
                dc.l $1590F680, $4F98256, $FE812590, $23900829, $9092812A
                dc.l $9206A381, $DD80E182, $9F810088, $93E0AF4A, $898592A8
                dc.l $81B3805A, $826D91A9, $4E58275, $92046D91, $17E9234
                dc.l $E2839103, $FD724192, $1C831234, $43FE5530, $23321343
                dc.l $1221340A, $808013A2, $80439D80, $D590B090, $B790809E
                dc.l $B09D801A, $C0CD801F, $C08E90F6, $8103C498, $97148B12
                dc.l $A390A090, $2681CDEE, $46320E9, $91B1ED92, $E5915920
                dc.l $E292E291, $84AD8100, $F1031CF6, $53C19CB0, $A10504
                dc.l $B5850883, $F93CF125, $AF36A500
                dc.b 0, $FF
