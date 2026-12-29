require 'spec_helper'

describe 'country descriptions' do
  def self.it_splits(number, expected)
    it { expect(Phony.split(number)).to eq expected }
  end

  describe 'regression' do
    it_splits '33630588659', %w[33 6 30 58 86 59]
  end

  describe 'splitting' do
    describe 'Ascension Island' do
      it_splits '24724766123', ['247', false, '247', '66123'] # Georgetown
      it_splits '24724740123', ['247', false, '247', '40123'] # Mobile
    end

    describe 'Afghanistan' do
      it_splits '93201234567', %w[93 20 1234567] # Kabul
    end

    describe 'Albania' do
      it_splits '355691234567', %w[355 69 123 4567] # Mobile 7 digits
      it_splits '35569123456', %w[355 69 123 456] # Mobile 6 digits
      it_splits '35541234567', %w[355 4 123 4567] # Tirana
    end

    describe 'Algeria' do
      it_splits '213211231234', %w[213 21 123 1234] # Algiers
      it_splits '213331231234', %w[213 33 123 1234] # Batna
    end

    describe 'Argentina' do
      it_splits '541112345678', %w[54 11 1234 5678]    # 2-digit area code / landline
      it_splits '542911234567', %w[54 291 123 4567]    # 3-digit area code / landline
      it_splits '542903123456', %w[54 2903 12 3456]    # 4-digit area code / landline
      it_splits '5491112345678', %w[54 911 1234 5678]  # 2-digit area code / international mobile
      it_splits '5492201234567', %w[54 9220 123 4567]  # 3-digit area code / international mobile
      it_splits '5492221123456', %w[54 92221 12 3456]  # 4-digit area code / international mobile
      it_splits '548001234567', %w[54 800 123 4567]    # Non-geographic number
    end

    describe 'Austria' do
      it_splits '43198110',        %w[43 1 98110]        # Vienna
      it_splits '4310000000',      %w[43 1 0000000]      # Vienna
      it_splits '43800123456789',  %w[43 800 123456789]  # Free
      it_splits '436780000000',    %w[43 678 0000 000]   # Mobile
      it_splits '4368100000000',   %w[43 681 0000 0000]  # Mobile
      it_splits '436880000000',    %w[43 688 0000 000]   # Mobile
      it_splits '4366900000000',   %w[43 669 0000 0000]  # Mobile
      it_splits '4367000000000',   %w[43 670 0000 0000]  # Mobile
      it_splits '4369000000000',   %w[43 690 0000 0000]  # Mobile
      it_splits '433161234567891', %w[43 316 1234567891] # Graz
      it_splits '432164123456789', %w[43 2164 123456789] # Rohrau
      it_splits '43720116987',     %w[43 720 116987]     # VoIP

      # mobile numbers can have from 7 to 10 digits in the subscriber number
      it_splits '436641234567',    %w[43 664 1234 567]
      it_splits '4366412345678',   %w[43 664 1234 5678]
      it_splits '43664123456789',  %w[43 664 1234 56789]
      it_splits '436641234567890', %w[43 664 1234 567890]
    end

    describe 'Australia' do
      it_splits '61512341234', %w[61 5 1234 1234] # Landline
      it_splits '61423123123', %w[61 423 123 123] # Mobile
      it_splits '61131212', %w[61 13 12 12] # 13 local rate
      it_splits '611300123123', %w[61 1300 123 123] # 1300 local rate
      it_splits '611800123123', %w[61 1800 123 123] # 1800 free call
    end

    describe 'Bahrain' do
      it_splits '97312345678', ['973', false, '1234', '5678']
    end

    describe 'Bangladesh' do
      it_splits '88021234567', %w[880 2 1234567]
      it_splits '8805112345', %w[880 51 12345]
      it_splits '88031123456', %w[880 31 123456]
      it_splits '88032112345', %w[880 321 12345]
      it_splits '8804311234567', %w[880 431 1234567]
      it_splits '880902012345', %w[880 9020 12345]
    end

    describe 'Belarus' do
      it_splits '375152123456', %w[375 152 123456]
      it_splits '375151512345', %w[375 1515 12345]
      it_splits '375163423456', %w[375 163 423456]
      it_splits '375163112345', %w[375 1631 12345]
      it_splits '375291234567', %w[375 29 1234567]
      it_splits '375800123', %w[375 800 123]
      it_splits '3758001234', %w[375 800 1234]
      it_splits '3758001234567', %w[375 800 1234567]
      it_splits '37582012345678', %w[375 820 12345678]
    end

    describe 'Belgium' do
      it_splits '3235551212', %w[32 3 555 12 12]   # Antwerpen
      it_splits '3250551212', %w[32 50 55 12 12]   # Brugge
      it_splits '3225551212', %w[32 2 555 12 12]   # Brussels
      it_splits '3295551914', %w[32 9 555 19 14]   # Gent
      it_splits '3245551414', %w[32 4 555 14 14]   # Liège
      it_splits '3216473200', %w[32 16 47 32 00]   # Leuven
      it_splits '32451035208', %w[32 451 03 52 08] # mobile (Digi)
      it_splits '32455123456', %w[32 455 12 34 56] # mobile (Voo)
      it_splits '32456123456', %w[32 456 12 34 56] # mobile (MobileViking)
      it_splits '32460123456', %w[32 460 12 34 56] # mobile (Proximus)
      it_splits '32465123456', %w[32 465 12 34 56] # mobile (Lycamobile)
      it_splits '32466123456', %w[32 466 12 34 56] # mobile (Vectone)
      it_splits '32467123456', %w[32 467 12 34 56] # mobile (Telenet)
      it_splits '32468123456', %w[32 468 12 34 56] # mobile (Telenet)
      it_splits '32469123456', %w[32 469 12 34 56] # mobile ()
      it_splits '32475123456', %w[32 475 12 34 56] # mobile (Proximus)
      it_splits '32485123456', %w[32 485 12 34 56] # mobile (Telenet)
      it_splits '32495123456', %w[32 495 12 34 56] # mobile (Orange)
      it_splits '3270123123', %w[32 70 123 123]       # Bus Service?
      it_splits '3278123123', %w[32 78 123 123]       # National rate service
      it_splits '3290123123', %w[32 901 23 123]       # National rate service
      it_splits '3280080404', %w[32 800 80 404]       # Apple support
    end

    describe 'Belize' do
      it_splits '5012051234', %w[501 205 1234]
    end

    describe 'Benin' do
      it_splits '22912345678', ['229', false, '12', '34', '56', '78']
      it_splits '2290112345678', ['229', false, '01', '12', '34', '56', '78']
    end

    describe 'Bolivia' do
      it_splits '59122772266', %w[591 2 277 2266]
    end

    describe 'Botswana' do
      it_splits '26780123456', %w[267 80 123 456]
      it_splits '2672956789', %w[267 29 567 89]
      it_splits '2674634567', %w[267 463 4567]
      it_splits '2675812345', %w[267 58 123 45]
      it_splits '26776712345', %w[267 7 6712 345]
      it_splits '26781234567', %w[267 8 1234 567]
    end

    describe 'Bosnia and Herzegovina' do
      it_splits '38766666666', %w[387 66 666 666]
      it_splits '38733123456', %w[387 33 123 456]
      it_splits '387603456789', %w[387 60 3456789]
      it_splits '387644123456', %w[387 64 4123456]
      it_splits '387671234567', %w[387 67 1234567]
    end

    describe 'Brazil' do
      it_splits '551122341234', %w[55 11 2234 1234]
      it_splits '5511981231234', %w[55 11 98123 1234] # São Paulo's 9 digits mobile
      it_splits '5521981231234', %w[55 21 98123 1234] # Rio de Janeiro's 9 digits mobile
      it_splits '551931311234', %w[55 19 3131 1234]
      it_splits '5531991311234', %w[55 31 99131 1234] # Belo Horizonte's 9th digit
      it_splits '5571991311234', %w[55 71 99131 1234] # Salvador's 9th digit
      it_splits '5579991311234', %w[55 79 99131 1234] # Sergipe's 9th digit
      it_splits '5547991311234', %w[55 47 99131 1234] # Santa Catarina's 9th digit
      it_splits '5541991311234', %w[55 41 99131 1234] # Parana's 9th digit
      it_splits '556734212121', %w[55 67 3421 2121]

      context 'with mobile numbers' do
        %w[
          11 12 13 14 15 16 17 18 19
          21 22 24 27 28
          31 32 33 34 35 37 38
          61 62 63 64 65 66 67 68 69
          71 73 74 75 77 79
          81 82 83 84 85 86 87 88 89
          91 92 93 94 95 96 97 98 99
          41 42 43 44 45 46
          47 48 49
          51 53 54 55
        ].each do |state_code|
          it_splits "55#{state_code}993051123", ['55', state_code, '99305', '1123']
        end
      end

      context 'with special numbers' do
        it_splits '5508002221234', %w[55 0800 222 1234]
        it_splits '558002221234', %w[55 800 222 1234]
        it_splits '5530032221', %w[55 3003 2221]
        it_splits '5540209999', %w[55 4020 9999]
        it_splits '5540038999', %w[55 4003 8999]
        it_splits '5540048999', %w[55 4004 8999]
      end

      context 'with service numbers' do
        it_splits '55100', ['55', '100', '']
        it_splits '55199', ['55', '199', '']
      end
    end

    describe 'Bulgaria' do
      it_splits '35929284000', %w[359 2 928 4000]   # Sofia
      it_splits '359878357523', %w[359 87 8357 523]
      it_splits '3593012345', %w[359 30 12345]
      it_splits '35930123456', %w[359 30 12 3456]
      it_splits '35943312345', %w[359 433 12345]
      it_splits '3596012345', %w[359 60 12345]
      it_splits '35969123456', %w[359 69 123456]
      it_splits '35970512345', %w[359 705 12345]
      it_splits '3597051234', %w[359 705 1234]
      it_splits '3597112345', %w[359 71 12345]
      it_splits '35979123456', %w[359 79 123456]
      it_splits '35980112345', %w[359 801 12345]
      it_splits '3598112345', %w[359 81 12345]
      it_splits '35986123456', %w[359 86 123456]
      it_splits '359881234567', %w[359 88 1234 567]
      it_splits '35990123456', %w[359 90 123456]
      it_splits '359988123456', %w[359 988 123456]
      it_splits '359998123456', %w[359 998 123456]
    end

    describe 'Cambodia' do
      it_splits '85512236142', %w[855 12 236 142]   # mobile (Mobitel)
      it_splits '855977100872', %w[855 97 710 0872] # mobile (Metfone)
      it_splits '855234601183', %w[855 23 460 1183] # Long fixed line (Phnom Penh)
      it_splits '85533234567', %w[855 33 234 567]   # Regular fixed line (Kampot)
    end

    describe 'Chile' do
      it_splits '5621234567', %w[56 2 1234567]       # Santiago
      it_splits '5675123456', %w[56 75 123456]       # Curico
      it_splits '56912345678', %w[56 9 12345678]     # Mobile
      it_splits '56137123456', %w[56 137 123 456] # Service
    end

    describe 'China' do
      it_splits '862112345678', %w[86 21 1234 5678]   # Shanghai
      it_splits '8675582193447', %w[86 755 8219 3447] # Shenzhen
      it_splits '869511234567', %w[86 951 123 4567]   # Yinchuan

      context 'with mobile numbers' do
        %w[
          130 131 132 133 134 135 136 137 138 139
          145 146 147 148 149
          150 151 152 153 155 156 157 158 159
          162 165 166 167
          170 171 172 173 174 175 176 177 178
          180 181 182 183 184 185 186 187 188 189
          190 191 192 193 195 196 197 198 199
        ].each do |prefix|
          it_splits "86#{prefix}12345678", ['86', prefix, '1234', '5678']
        end
      end
    end

    describe 'Colombia' do
      it_splits '5711234567', %w[57 1 123 4567] # Outdated.
      it_splits '573101234567', %w[57 310 123 4567] # mobile
    end

    describe 'Croatia' do
      it_splits '38521695900',  %w[385 21 695 900]  # Landline
      it_splits '38514566666',  %w[385 1 4566 666]  # Landline (Zagreb)
      it_splits '38599444999',  %w[385 99 444 999]  # Mobile
      it_splits '385918967509', %w[385 91 896 7509] # Mobile
      it_splits '3858001234',   %w[385 800 1234]    # Toll free
      it_splits '385800123456', %w[385 800 123 456] # Toll free
      it_splits '3856012345',   %w[385 60 12 345]   # Premium rate
      it_splits '38562123456',  %w[385 62 123 456]  # Premium, personal and UAN
    end

    describe 'Cuba' do
      it_splits '5351231234', %w[53 5123 1234] # Mobile
      it_splits '5371234567', %w[53 7 1234567] # Havana
      it_splits '5342123456', %w[53 42 123456] # Villa Clara
    end

    describe 'Cyprus' do
      it_splits '35712322123456', %w[357 123 22 123456] # Voicemail
      it_splits '35722123456',    %w[357 22 123456]        # Fixed
      it_splits '35791123456',    %w[357 91 123456]        # Mobile
    end

    describe 'Denmark' do
      it_splits '4532121212', ['45', false, '32', '12', '12', '12']
    end

    describe 'Egypt' do
      it_splits '20212345678', %w[20 2 12345678]
      it_splits '20921234567', %w[20 92 1234567]
      it_splits '20951234567', %w[20 95 1234567]
    end

    describe 'Equatorial Guinea' do
      it_splits '240222201123', ['240', false, '222', '201', '123']
      it_splits '240335201123', ['240', false, '335', '201', '123']
    end

    describe 'Estonia' do
      it_splits '3723212345',  %w[372 321 2345]   # Landline
      it_splits '37251231234', %w[372 5123 1234]  # Mobile
      it_splits '3728001234',  %w[372 800 1234]   # Freephone
      it_splits '37281231234', %w[372 8123 1234]  # Mobile
      it_splits '37282231234', %w[372 8223 1234]  # Mobile
      it_splits '37252212345', %w[372 5221 2345]  # Mobile
      it_splits '3725221234', %w[372 5221 234] # Mobile
      it_splits '37270121234', %w[372 7012 1234] # Premium
    end

    describe 'Finland' do
      it_splits '3589123123', %w[358 9 123 123] # Helsinki
      it_splits '3581912312', %w[358 19 123 12] # Nylandia
      it_splits '3585012312', %w[358 50 123 12] # Mobile
      it_splits '35860012345', %w[358 6001 23 45] # Service
    end

    describe 'France' do
      it_splits '33112345678', %w[33 1 12 34 56 78] # Paris
      it_splits '33812345678', %w[33 8 12 34 56 78] # Service number
    end

    describe 'Georgia' do
      it_splits '99522012345', %w[995 220 123 45]
      it_splits '995321234567', %w[995 32 123 4567]
      it_splits '995342123456', %w[995 342 123 456]
      it_splits '995596123456', %w[995 596 123 456]
    end

    describe 'Germany' do
      it_splits '493038625454',    %w[49 30 386 25454]   # Berlin
      it_splits '4932221764542',   %w[49 32 221 764542]  # Non-Geographical
      it_splits '4922137683323',   %w[49 221 376 83323]  # Cologne
      it_splits '497614767676',    %w[49 761 476 7676]   # Freiburg im Breisgau
      it_splits '4921535100',      %w[49 2153 510 0]     # Nettetal-Lobberich
      it_splits '493434144602',    %w[49 34341 446 02]   # Geithain

      it_splits '491805878323',    %w[49 180 587 8323]   # Service number
      it_splits '491815878323',    %w[49 181 587 8323]   # Service number
      it_splits '498001234567',    %w[49 800 123 4567]   # Service number
      it_splits '49800222340010',  %w[49 800 222 340010] # Service number

      it_splits '4915111231234',   %w[49 151 1123 1234]  # Mobile number
      it_splits '4915771231234',   %w[49 1577 123 1234]  # Mobile number
      it_splits '491601234567',    %w[49 160 1234 567]   # Mobile number
      it_splits '4916312345678',   %w[49 163 1234 5678]  # Mobile number
      it_splits '4915211231234',   %w[49 1521 123 1234]  # Mobile number
    end

    describe 'Ghana' do
      it_splits '233302123456', %w[233 30 212 3456] # Mobile Vodafone, Accra
    end

    describe 'Gibraltar' do
      it_splits '35020012345', %w[350 200 12345] # Fixed
      it_splits '35021112345', %w[350 211 12345] # Fixed
      it_splits '35022212345', %w[350 222 12345] # Fixed
      it_splits '35054123456', %w[350 54 123456] # Mobile
      it_splits '35056123456', %w[350 56 123456] # Mobile
      it_splits '35057123456', %w[350 57 123456] # Mobile
      it_splits '35058123456', %w[350 58 123456] # Mobile
      it_splits '35060123456', %w[350 60 123456] # Mobile
      it_splits '3508012', ['350', '8012', ''] # Freephone
    end

    describe 'Greece' do
      it_splits '302142345678', %w[30 21 4234 5678]
      it_splits '302442345678', %w[30 24 4234 5678]
      it_splits '305034571234', %w[30 50 3457 1234]
      it_splits '306901234567', %w[30 690 123 4567]
      it_splits '307001234567', %w[30 70 0123 4567]
      it_splits '308001001234', %w[30 800 100 1234]
      it_splits '308011001234', %w[30 801 100 1234]
      it_splits '308071001234', %w[30 807 100 1234]
      it_splits '308961001234', %w[30 896 100 1234]
      it_splits '309011234565', %w[30 901 123 4565]
      it_splits '309091234565', %w[30 909 123 4565]
    end

    describe 'Haiti' do
      it_splits '50922121234', %w[509 22 12 1234]
    end

    describe 'Hong Kong' do
      it_splits '85212341234', ['852', false, '1234', '1234'] # Other Numbers
      it_splits '852800121234', %w[852 800 12 1234] # Toll Free
    end

    describe 'Hungary' do
      it_splits '3612345678', %w[36 1 234 5678]
      it_splits '3622123456', %w[36 22 123 456]
    end

    describe 'Iceland' do
      it_splits '354112',     ['354', false, '112']         # Emergency TODO
      it_splits '3544211234', ['354', false, '421', '1234'] # Keflavík
      it_splits '3544621234', ['354', false, '462', '1234'] # Akureyri
      it_splits '3545511234', ['354', false, '551', '1234'] # Reykjavík
    end

    describe 'Indonesia' do
      it_splits '6242323032', %w[62 4 2323 032]
      it_splits '6285220119289', %w[62 852 2011 9289]
      it_splits '62217815263', %w[62 21 781 5263]
      it_splits '6213123', %w[62 13 123]
      it_splits '6213123456', %w[62 13 123 456]
      it_splits '6217412', %w[62 174 12]
      it_splits '6217412345', %w[62 174 12 345]
      it_splits '6217712', %w[62 177 12]
      it_splits '6217712123456', %w[62 177 1212 3456]
      it_splits '62178123', %w[62 178 123]
      it_splits '6217812345', %w[62 178 123 45]
      it_splits '622112345', %w[62 21 123 45]
      it_splits '622112345567', %w[62 21 1234 5567]
      it_splits '622212345', %w[62 22 123 45]
      it_splits '62221234567', %w[62 22 123 4567]
      it_splits '622200000000', %w[62 22 0000 0000]
      it_splits '6222000000000', %w[62 22 000 000 000]
      it_splits '624311234', %w[62 4 311 234]
      it_splits '62431123456', %w[62 4 3112 3456]
      it_splits '624311234567', %w[62 4 3112 34567]
      it_splits '625121234567', %w[62 5 1212 34567]
      it_splits '6262212345', %w[62 6 221 2345]
      it_splits '62622123456', %w[62 6 2212 3456]
      it_splits '626221234567', %w[62 6 2212 34567]
      it_splits '6270123456', %w[62 70 123 456]
      it_splits '6271123456', %w[62 71 123 456]
      it_splits '62711234567', %w[62 71 123 4567]
      it_splits '62810123456', %w[62 810 123 456]
      it_splits '6281012345678', %w[62 810 1234 5678]
      it_splits '628151234567', %w[62 815 123 4567]
      it_splits '62820123456', %w[62 820 123 456]
      it_splits '628231234567', %w[62 823 123 4567]
      it_splits '6282312345678', %w[62 823 1234 5678]
      it_splits '6287012345', %w[62 870 123 45]
      it_splits '62877123456', %w[62 877 123 456]
      it_splits '62881123456', %w[62 881 123 456]
      it_splits '6288112345656', %w[62 881 1234 5656]
      it_splits '62881123456567', %w[62 881 1234 56567]
      it_splits '628990344805', %w[62 899 034 4805]
      it_splits '6291234567', %w[62 9 1234 567]
      it_splits '629123456789', %w[62 9 123 456 789]
    end

    describe 'India' do
      it_splits '919911182111', %w[91 99 111 82 111] # mobile
      it_splits '912212345678', %w[91 22 123 45 678] # New Delhi
      it_splits '911411234567', %w[91 141 123 45 67] # Jaipur
      it_splits '913525123456', %w[91 3525 123 456] # DALKHOLA
      it_splits '914433993939', %w[91 44 339 93 939]
    end

    describe 'Iran' do
      it_splits '982112341234', %w[98 21 1234 1234] # Teheran
      it_splits '989191231234', %w[98 919 123 1234] # Example Cell Phone
    end

    describe 'Ireland' do
      it_splits '35311234567',  %w[353 1 123 4567]  # Dublin, 7 digit subscriber #
      it_splits '353539233333', %w[353 53 923 3333] # Wexford, 7 digit subscriber
      it_splits '3532212345',   %w[353 22 12345] # Mallow, 5 digit subscriber #
      it_splits '353441234567', %w[353 44 123 4567] # Mullingar, Castlepollard, Tyrellspass 7 digit subscriber #
      it_splits '35345123456',  %w[353 45 123456] # Naas, 6 digit subscriber #
      it_splits '353801234567', %w[353 80 123 4567] # Mobile
      it_splits '353761234567', %w[353 76 123 4567] # VoIP
      it_splits '353800123456', %w[353 800 123456]     # Freefone
      it_splits '353000123456', %w[353 000 123456]     # Default fixed 3 split for unrecognized
    end

    describe 'Israel (972)' do
      it_splits '972100',       %w[972 1 00] # Police
      it_splits '97221231234',  %w[972 2 123 1234]         # Jerusalem Area
      it_splits '97282411234',  %w[972 8 241 1234]         # Gaza Strip (Palestine)
      it_splits '97291231234',  %w[972 9 123 1234]         # Sharon Area
      it_splits '972501231234', %w[972 50 123 1234]        # Mobile (Pelephone)
      it_splits '972591231234', %w[972 59 123 1234]        # Mobile Jawwal (Palestine)
      it_splits '972771231234', %w[972 77 123 1234]        # Cable Phone Services
      it_splits '9721700123123', %w[972 1 700 123 123] # Cable Phone Services
      it_splits '972511234567', %w[972 51 123 4567]        # Mobile (We4G)
      it_splits '972791111111', %w[972 79 111 1111]        # Landline (Hallo, Cellact, Telzar)
    end

    describe 'Israel (970)' do
      it_splits '97021231234',  %w[970 2 123 1234]  # Jerusalem Area
      it_splits '97082411234',  %w[970 8 241 1234]  # Gaza Strip (Palestine)
      it_splits '97091231234',  %w[970 9 123 1234]  # Sharon Area
      it_splits '970501231234', %w[970 50 123 1234]  # Mobile (Pelephone)
      it_splits '970591231234', %w[970 59 123 1234]  # Mobile Jawwal (Palestine)
      it_splits '970771231234', %w[970 77 123 1234]  # Cable Phone Services
      it_splits '9701700123123', %w[970 1 700 123 123] # Cable Phone Services
    end

    describe 'Italy' do
      it_splits '39348695281',  %w[39 348 695 281]        # Mobile (6-digit subscriber no. - rare, but still used)
      it_splits '393486952812', %w[39 348 695 2812]       # Mobile (7-digit subscriber no. - common)
      it_splits '3934869528123', %w[39 348 695 2812 3] # Mobile (8-digit subscriber no - new)
      it_splits '393357210488', %w[39 335 721 0488] # Mobile
      it_splits '393248644272', %w[39 324 864 4272] # Mobile
      it_splits '390612341',    %w[39 06 12341] # Roma 5 digit
      it_splits '3906123412',   %w[39 06 1234 12]   # Roma 6 digit
      it_splits '39061234123',  %w[39 06 1234 123]  # Roma 7 digit
      it_splits '390612341234', %w[39 06 1234 1234] # Roma 8 digit
      it_splits '3902888388',   %w[39 02 8883 88] # Milano 6 digit
      it_splits '39028883888',  %w[39 02 8883 888] # Milano 7 digit
      it_splits '390288838883', %w[39 02 8883 8883] # Milano 8 digit
      it_splits '390141595661', %w[39 0141 595 661] # Asti
      it_splits '3903123391',   %w[39 031 23391]   # Como
      it_splits '390909709511', %w[39 090 9709511] # Barcellona
      it_splits '390471811353', %w[39 0471 811 353] # Bolzano
      it_splits '3905745730', %w[39 0574 5730] # Prato
      it_splits '3901852678610', %w[39 0185 2678610] # Rapallo/Chiavari (7-digit subscriber)
      it_splits '3901856678610', %w[39 0185 6678610] # Rapallo/Chiavari (7-digit subscriber)
    end

    describe 'Japan' do
      it_splits '81312345678', %w[81 3 1234 5678] # Tokyo
      it_splits '81612345678', %w[81 6 1234 5678] # Osaka
      it_splits '818001001234', %w[81 800 100 1234] # Freephone
      it_splits '81120123456', %w[81 120 123 456] # Freephone
      it_splits '81111234567', %w[81 11 123 4567]
      it_splits '81123123456', %w[81 123 12 3456]
      it_splits '81126712345', %w[81 1267 1 2345]
      it_splits '812012345678', %w[81 20 1234 5678] # Pager(Calling Party Pay)
      it_splits '815012345678', %w[81 50 1234 5678] # IP Telephone
      it_splits '816012345678', %w[81 60 1234 5678] # UPT
      it_splits '817012345678', %w[81 70 1234 5678] # PHS
      it_splits '818012345678', %w[81 80 1234 5678] # Cellular
      it_splits '819012345678', %w[81 90 1234 5678] # Cellular
      it_splits '810570123456', %w[81 570 123 456]  # Navi-dial
      it_splits '810180123456', %w[81 180 123 456]  # Tele-gong/Tele-dome
    end

    describe 'Kenya' do
      it_splits '254201234567', %w[254 20 1234567] # Nairobi
      it_splits '254111234567', %w[254 11 1234567] # Mombasa
      it_splits '254723100220', %w[254 723 100220] # Mombasa
    end

    describe 'Kosovo' do
      it_splits '38329000000', %w[383 29 000 000] # Landline
      it_splits '38344000000', %w[383 44 000 000] # Mobile
    end

    describe 'Kyrgyzstan' do
      it_splits '996312212345', %w[996 312 212 345]
      it_splits '996315212345', %w[996 315 212 345]
      it_splits '996313121234', %w[996 3131 212 34]
      it_splits '996394621234', %w[996 3946 212 34]
      it_splits '996501234567', %w[996 50 123 4567]
      it_splits '996521234567', %w[996 52 123 4567]
      it_splits '996581234567', %w[996 58 123 4567]
      it_splits '996800123456', %w[996 800 123 456]
    end

    describe 'Lithuania' do
      it_splits '37070012123', %w[370 700 12 123]     # Service
      it_splits '37061212123', %w[370 612 12 123]     # Mobile
      it_splits '37051231212', %w[370 5 123 12 12] # Vilnius
      it_splits '37037121212', %w[370 37 12 12 12] # Kaunas
      it_splits '37044011212', %w[370 440 1 12 12] # Skuodas
    end

    describe 'Luxembourg' do
      it_splits '352222809',       %w[352 22 28 09]
      it_splits '35226222809',     %w[352 2622 28 09]
      it_splits '352621123456',    %w[352 621 123 456]
      it_splits '3524123456',      %w[352 41 23 45 6]
      it_splits '352602112345678', %w[352 6021 12 34 56 78]
      it_splits '352370431',       %w[352 37 04 31]
      it_splits '35227855',        %w[352 27 85 5]
      it_splits '352445566',       %w[352 44 55 66]
      it_splits '352545258',       %w[352 54 52 58]
      it_splits '352818181',       %w[352 81 81 81]
      it_splits '3523572141',      %w[352 35 72 14 1]
      it_splits '3522634731',      %w[352 26 34 73 1]
      it_splits '352264412701',    %w[352 26 44 12 701]
    end

    describe 'Macedonia' do
      it_splits '38921234567', %w[389 2 123 4567] # Skopje
      it_splits '38931234567', %w[389 3 123 4567] # Eastern Macedonia
      it_splits '38941234567', %w[389 4 123 4567] # Western Macedonia
      it_splits '38951234567', %w[389 5 123 4567] # Premium
      it_splits '38971234567', %w[389 7 123 4567] # Mobile
    end

    describe 'Macao' do
      it_splits '85328123456', %w[853 28 12 3456] # Landline
      it_splits '85381234567', %w[853 8 123 4567] # Landline
      it_splits '85361234567', %w[853 6 123 4567] # Mobile
    end

    describe 'Malaysia' do
      it_splits '6082123456',   %w[60 82 123456] # Kuching
      it_splits '60312345678',  %w[60 3 12345678] # Kuala Lumpur
      it_splits '60212345678',  %w[60 2 12345678] # Singapore
      it_splits '60111231234', %w[60 11 123 1234] # Mobile
      it_splits '601112312345', %w[60 11 123 12345] # Mobile
      it_splits '60800121234',  %w[60 800 12 1234] # Freephone
      # it_splits '60112',       ['60', '112'] # Service
    end

    describe 'Malta' do
      it_splits '35621231234', %w[356 2123 1234] # Fixed
      it_splits '35677123456', %w[356 77 123456] # Mobile
      it_splits '35698123456', %w[356 98 123456] # Mobile
      it_splits '35651231234', %w[356 5123 1234] # Voice Mail
    end

    describe 'Mexico' do
      it_splits '525512121212',  %w[52 55 1212 1212] # Mexico City
      it_splits '5215512121212', %w[52 1 55 1212 1212] # Mexico City cell phone from abroad
      it_splits '526641231212',  %w[52 664 123 1212] # Tijuana
      it_splits '5216641231212', %w[52 1 664 123 1212] # Tijuana cell phone from abroad
      it_splits '520446641231212', %w[52 044 664 123 1212] # Tijuana cell phone local from landline
    end

    describe 'Monaco' do
      it_splits '37741123456', %w[377 41 12 34 56] # Mobile
      it_splits '377612345678', %w[377 6 12 34 56 78] # Mobile
    end

    describe 'Montenegro' do
      it_splits '38280123456', %w[382 80 123 456]
      it_splits '3822012345', %w[382 20 123 45]
      it_splits '38220123456', %w[382 20 123 456]
      it_splits '38232123456', %w[382 32 123 456]
      it_splits '38278103456', %w[382 78 103 456]
      it_splits '38263123', %w[382 63 123]
      it_splits '382631234567890', %w[382 63 123 456 7890]
      it_splits '38277103456', %w[382 77 103 456]
      it_splits '38294103456', %w[382 94 103 456]
      it_splits '38288103456', %w[382 88 103 456]
      it_splits '3826812', %w[382 68 12]
      it_splits '382681212345678', %w[382 68 12 1234 5678]
      it_splits '38270123', %w[382 70 123]
      it_splits '382701234567890', %w[382 70 123 456 7890]
    end

    describe 'Morocco' do
      it_splits '212537718685', %w[212 53 7718 685]
      it_splits '212612345678', %w[212 6 12 34 56 78]
    end

    describe 'The Netherlands' do
      it_splits '31612345678', %w[31 6 12 34 56 78] # mobile
      it_splits '31201234567', %w[31 20 123 4567]
      it_splits '31222123456', %w[31 222 123 456]
      it_splits '3197012345678', %w[31 970 1234 5678] # machine-to-machine
    end

    describe 'Norfolk Island' do
      it_splits '672321234', %w[672 3 21 234] # fixed
      it_splits '672351234', %w[672 3 51 234] # mobile
    end

    describe 'Norway' do
      it_splits '4721234567', ['47', false, '21', '23', '45', '67']
      it_splits '4731234567', ['47', false, '31', '23', '45', '67']
      it_splits '4741234567', ['47', false, '412', '34', '567']
      it_splits '4751234567', ['47', false, '51', '23', '45', '67']
      it_splits '4761234567', ['47', false, '61', '23', '45', '67']
      it_splits '4771234567', ['47', false, '71', '23', '45', '67']
      it_splits '4781234567', ['47', false, '812', '34', '567']
      it_splits '4791234567', ['47', false, '912', '34', '567']
    end

    describe 'Oman' do
      it_splits '96824423123', %w[968 24 423 123]
      it_splits '96825423123', %w[968 25 423 123]
    end

    describe 'Pakistan' do
      it_splits '922112345678', %w[92 21 1234 5678]
      it_splits '92221234567', %w[92 22 1234 567]
      it_splits '92232123456', %w[92 232 123 456]
      it_splits '923012345678', %w[92 30 1234 5678]
      it_splits '92111332211', %w[92 111 332 211]
      it_splits '9251111332211', %w[92 51 111 332 211]
      it_splits '9242111332211', %w[92 42 111 332 211]
      it_splits '92998111332211', %w[92 998 111 332 211]
      it_splits '925828111332211', %w[92 5828 111 332 211]
    end

    describe 'Paraguay (Republic of)' do
      it_splits '59521123456', %w[595 21 123 456]
      it_splits '595211234567', %w[595 21 123 4567]
      it_splits '595345123456', %w[595 345 123 456]
      it_splits '595961611234', %w[595 96 161 1234]
    end

    describe 'Peru' do
      it_splits '5111231234', %w[51 1 123 1234] # Lima
      it_splits '51912341234', %w[51 9 1234 1234] # mobile
      it_splits '5184123123', %w[51 84 123 123] # Cuzco, best effort
    end

    describe 'Philippines' do
      it_splits '6321234567', %w[63 2 1234567]
      it_splits '63289889999', %w[63 2 89889999]
      it_splits '6321234567890', %w[63 2 1234567890]
      it_splits '632123456789012', %w[63 2 123456789012]
      it_splits '639121234567', %w[63 912 1234567]
      it_splits '63881234567', %w[63 88 1234567]
    end

    describe 'Poland' do
      it_splits '48123456789', %w[48 12 345 67 89] # Landline
      it_splits '48501123456', %w[48 501 123 456]     # Mobile
      it_splits '48571123456', %w[48 571 123 456]     # Mobile
      it_splits '48451123456', %w[48 451 123 456]     # Mobile
      it_splits '48800123456', %w[48 800 123 456]     # Free
      it_splits '48801123456', %w[48 801 123 456]     # Shared cost
      it_splits '48701123456', %w[48 701 123 456]     # Premium
    end

    describe 'Portugal' do
      it_splits '351211231234', %w[351 21 123 1234] # Lisboa
      it_splits '351241123123', %w[351 241 123 123] # Abrantes
      it_splits '351931231234', %w[351 93 123 1234] # mobile
    end

    describe 'Qatar' do
      it_splits '9741245123456', %w[974 1245 123 456]
      it_splits '9742613456', %w[974 26 134 56]
      it_splits '97433123456', %w[974 33 123 456]
      it_splits '97444412456', %w[974 44 412 456]
      it_splits '9748001234', %w[974 800 12 34]
      it_splits '9749001234', %w[974 900 12 34]
      it_splits '97492123', %w[974 92 123]
      it_splits '97497123', %w[974 97 123]
    end

    describe 'Romania' do
      it_splits '40211231234', %w[40 21 123 1234] # Bucureşti
      it_splits '40721231234', %w[40 72 123 1234] # mobile
      it_splits '40791231234', %w[40 79 123 1234] # mobile
      it_splits '40249123123', %w[40 249 123 123] # Olt
    end

    describe 'Russia' do
      it_splits '78122345678',   %w[7 812 234 56 78] # Russia 3-digit
      it_splits '74012771077',   %w[7 4012 77 10 77] # Russia 4-digit
      it_splits '78402411212',   %w[7 84024 1 12 12] # Russia 5-digit
      it_splits '79296119119',   %w[7 929 611 91 19] # Russia 3-digit, Megafon Mobile
      it_splits '79691234567',   %w[7 969 123 45 67] # Russia 3-digit, Beeline
      it_splits '79771234567',   %w[7 977 123 45 67] # Russia 3-digit
      it_splits '79961234567',   %w[7 996 123 45 67] # Russia 3-digit
      it_splits '79991234567',   %w[7 999 123 45 67] # Russia 3-digit
      it_splits '7840121212',    %w[7 840 12 1212]  # Abhasia
      it_splits '7799121212',    %w[7 799 12 1212]  # Kazachstan
      it_splits '7995344121212', %w[7 995 344 12 1212] # South Osetia
      it_splits '7209175276',    %w[7 209 17 5276] # Fantasy number
    end

    describe 'Rwanda' do
      it_splits '250781234567', %w[250 78 1234567] # mobile
      it_splits '250721234567', %w[250 72 1234567] # mobile
      it_splits '250731234567', %w[250 73 1234567] # mobile
      it_splits '250791234567', %w[250 79 1234567] # mobile
      it_splits '250251234567', %w[250 25 1234567] # fixed
      it_splits '25006123456',  %w[250 06 123456]  # fixed
    end

    describe 'Sao Tome and Principe' do
      it_splits '2392220012', %w[239 2 220 012]
      it_splits '2399920012', %w[239 9 920 012]
    end

    describe 'South Korea' do
      it_splits '82212345678',  %w[82 2 1234 5678]  # Seoul (8 digits)
      it_splits '8227111222',   %w[82 2 711 1222]   # Seoul (7 digits)
      it_splits '825112345678', %w[82 51 1234 5678] # Busan (8 digits)
      it_splits '82511234567',  %w[82 51 123 4567]  # Busan (7 digits)
      it_splits '821027975588', %w[82 10 2797 5588] # mobile
      it_splits '821087971234', %w[82 10 8797 1234] # mobile
    end

    describe 'Serbia' do
      it_splits '38163512529', %w[381 63 512 529]
    end

    describe 'South Sudan' do
      it_splits '211123212345', %w[211 123 212 345]
      it_splits '211973212345', %w[211 973 212 345]
    end

    describe 'Sudan' do
      it_splits '249187171100', %w[249 18 717 1100]
    end

    describe 'Thailand' do
      it_splits '6621231234',  %w[66 2 123 1234]  # Bangkok
      it_splits '6636123123',  %w[66 36 123 123]  # Lop Buri
      it_splits '66851234567', %w[66 851 234 567] # Lop Buri
      it_splits '66921234567', %w[66 921 234 567] # mobile
    end

    describe 'Tunesia' do
      it_splits '21611231234', %w[216 1 123 1234] # Ariana
      it_splits '21621231234', %w[216 2 123 1234] # Bizerte
    end

    describe 'Salvador (El)' do
      it_splits '50321121234', %w[503 2112 1234] # Fixed number
      it_splits '50361121234', %w[503 6112 1234] # Mobile number
    end

    describe 'Singapore' do
      it_splits '6561231234',   ['65', false, '6123', '1234'] # Fixed line
      it_splits '6501234567',   ['65', false, '0123', '4567'] # Fixed line starting with 0
      it_splits '658008521234', ['65', false, '800', '852', '1234'] # International Toll Free Service (ITFS) and Home Country Direct Service (HCDS) Numbers
    end

    describe 'Slovakia' do
      it_splits '421912123456', %w[421 912 123456] # Mobile
      it_splits '421212345678', %w[421 2 12345678] # Bratislava
      it_splits '4212123',      %w[421 2 123] # Bratislava Short
      it_splits '421371234567', %w[421 37 1234567] # Nitra / Other
      it_splits '42137123',     %w[421 37 123] # Nitra / Other Short
    end

    describe 'Slovenia' do
      it_splits '38651234567', %w[386 51 234 567]  # Mobile
      it_splits '38611234567', %w[386 1 123 4567]  # LJUBLJANA
    end

    describe 'Spain' do
      it_splits '34600123456', %w[34 600 123 456] # Mobile
      it_splits '34900123456', %w[34 900 123 456] # Special
      it_splits '34931234567', %w[34 93 123 45 67] # Landline large regions
      it_splits '34975123456', %w[34 975 12 34 56] # Landline
      it_splits '34123456789', %w[34 123 456 789] # Default
    end

    describe 'Sri Lanka' do
      it_splits '94711231212', %w[94 71 123 12 12] # Mobile
    end

    describe 'Sweden' do
      it_splits '46812345678', %w[46 8 123 45 678] # Stockholm
      it_splits '46111234567', %w[46 11 123 45 67]
      it_splits '46721234567', %w[46 72 123 45 67] # mobile
      it_splits '46791234567', %w[46 79 123 45 67] # mobile
      it_splits '46125123456', %w[46 125 12 34 56]
      it_splits '46770820180', %w[46 77 082 01 80]
      it_splits '4641712345',  %w[46 417 123 45]
      it_splits '46513123456', %w[46 513 12 34 56]
    end

    describe 'Switzerland' do
      it_splits '41443643532', %w[41 44 364 35 32] # Zurich (usually)
      it_splits '41800334455', %w[41 800 334 455] # Service number
      it_splits '41860443643532', %w[41 860 44 364 35 32] # Voicemail access
      it_splits '41900123456', %w[41 900 123 456]     # Business Number
      it_splits '41901123456', %w[41 901 123 456]     # Business Number Entertainment
      it_splits '41906123456', %w[41 906 123 456]     # Business Number Adult Entertainment
    end

    describe 'Tanzania' do
      it_splits '255221231234', %w[255 22 123 1234] # Dar Es Salaam
      it_splits '255651231234', %w[255 65 123 1234] # TIGO
      it_splits '255861123123', %w[255 861 123 123] # Special Rates
    end

    describe 'Turkey' do
      it_splits '903121234567', %w[90 312 123 4567] # Ankara
    end

    describe 'Uganda' do
      it_splits '256414123456', %w[256 41 4123456] # Kampania
      it_splits '256464441234', %w[256 464 441234] # Mubende
    end

    describe 'The UK' do
      it_splits '442075671113', %w[44 20 7567 1113] # [2+8] London
      it_splits '442920229901', %w[44 29 2022 9901] # [2+8] Cardiff
      it_splits '441134770011', %w[44 113 477 0011] # [3+7] Leeds
      it_splits '441412770022', %w[44 141 277 0022] # [3+7] Glasgow
      it_splits '441204500532', %w[44 1204 500532]     # [4+6] Bolton
      it_splits '44120462532', %w[44 1204 62532]       # [4+5] Bolton
      it_splits '441333247700', %w[44 1333 247700]     # [4+6] Leven (Fife)
      it_splits '441382229845', %w[44 1382 229845]     # [4+6] Dundee
      it_splits '441420700378', %w[44 1420 700378]     # [4+6] Alton
      it_splits '44142080378', %w[44 1420 80378]       # [4+5] Alton
      it_splits '441475724688', %w[44 1475 724688]     # [4+6] Greenock
      it_splits '441539248756', %w[44 1539 248756]     # [4+6] Kendal (Mixed area)
      it_splits '441539648788', %w[44 15396 48788]     # [5+5] Sedbergh (Mixed area)
      it_splits '441652757248', %w[44 1652 757248]     # [4+6] Brigg
      it_splits '441664333456', %w[44 1664 333456]     # [4+6] Melton Mowbray
      it_splits '441697222555', %w[44 1697 222555]     # [4+6] Brampton (Mixed area)
      it_splits '441697388555', %w[44 16973 88555]     # [5+5] Wigton (Mixed area)
      it_splits '441697433777', %w[44 16974 33777]     # [5+5] Raughton Head (Mixed area)
      it_splits '44169772333', %w[44 16977 2333]       # [5+4] Brampton (Mixed area)
      it_splits '441697744888', %w[44 16977 44888]     # [5+5] Brampton (Mixed area)
      it_splits '441757850526', %w[44 1757 850526]     # [4+6] Selby
      it_splits '441890234567', %w[44 1890 234567]     # [4+6] Coldstream (ELNS area)
      it_splits '441890595378', %w[44 1890 595378]     # [4+6] Ayton (ELNS area)
      it_splits '441931306526', %w[44 1931 306526]     # [4+6] Shap
      it_splits '441946555777', %w[44 1946 555777]     # [4+6] Whitehaven (Mixed area)
      it_splits '44194662888', %w[44 1946 62888]       # [4+5] Whitehaven (Mixed area)
      it_splits '441946722444', %w[44 19467 22444]     # [5+5] Gosforth (Mixed area)
      it_splits '441987705337', %w[44 1987 705337]     # [4+6] Ebbsfleet
      it_splits '443005828323', %w[44 300 582 8323] # Non-geographic (NTS)
      it_splits '443334253344', %w[44 333 425 3344] # Non-geographic (NTS)
      it_splits '443437658834', %w[44 343 765 8834] # Non-geographic (NTS)
      it_splits '443452273512', %w[44 345 227 3512] # Non-geographic (NTS)
      it_splits '443707774444', %w[44 370 777 4444] # Non-geographic (NTS)
      it_splits '443725247722', %w[44 372 524 7722] # Non-geographic (NTS)
      it_splits '44500557788',  %w[44 500 557788] # Freefone (500 + 6)
      it_splits '445575671113', %w[44 55 7567 1113] # Corporate numbers
      it_splits '445644775533', %w[44 56 4477 5533] # LIECS/VoIP
      it_splits '447020229901', %w[44 70 2022 9901] # Personal numbers
      it_splits '447688554246', %w[44 76 8855 4246] # Pager
      it_splits '447180605207', %w[44 7180 605207]     # Mobile
      it_splits '447480605207', %w[44 7480 605207]     # Mobile
      it_splits '447624605207', %w[44 7624 605207]     # Mobile (Isle of Man)
      it_splits '447780605207', %w[44 7780 605207]     # Mobile
      it_splits '447980605207', %w[44 7980 605207]     # Mobile
      it_splits '44800557788',  %w[44 800 557788]      # Freefone (800 + 6)
      it_splits '448084682355', %w[44 808 468 2355] # Freefone (808 + 7)
      it_splits '448005878323', %w[44 800 587 8323] # Freefone (800 + 7), regression
      it_splits '448437777334', %w[44 843 777 7334] # Non-geographic (NTS)
      it_splits '448457777334', %w[44 845 777 7334] # Non-geographic (NTS)
      it_splits '448707777334', %w[44 870 777 7334] # Non-geographic (NTS)
      it_splits '448727777334', %w[44 872 777 7334] # Non-geographic (NTS)
      it_splits '449052463456', %w[44 905 246 3456] # Non-geographic (PRS)
      it_splits '449122463456', %w[44 912 246 3456] # Non-geographic (PRS)
      it_splits '449832463456', %w[44 983 246 3456] # Non-geographic (SES)
    end

    describe 'US' do
      it_splits '15551115511', %w[1 555 111 5511]
    end

    describe 'Venezuela' do
      it_splits '582121234567', %w[58 212 1234567]
    end

    describe 'Vietnam' do
      it_splits '8498123456', %w[84 98 123456] # Viettel Mobile
      it_splits '8499612345', %w[84 99 612345] # GTel
      it_splits '842421234567', %w[84 24 2123 4567] # Hanoi
      it_splits '842841234567', %w[84 28 4123 4567] # Ho Chi Minh City
      it_splits '84341234567', %w[84 34 1234567] # Viettel
      it_splits '84841234567', %w[84 84 1234567] # Vinaphone
      it_splits '8419001212', %w[84 1900 1212] # Vinaphone
      it_splits '841900541234', %w[84 1900 541234] # Vinaphone
    end

    describe 'Zambia' do
      it_splits '260211123456', %w[260 211 123456] # Fixed
      it_splits '260955123456', %w[260 95 512 3456] # Mobile
      it_splits '260967123456', %w[260 96 712 3456] # Mobile
      it_splits '260978123456', %w[260 97 812 3456] # Mobile
      it_splits '260800123456', %w[260 800 123 456] # Toll free
    end

    describe 'New Zealand' do
      it_splits '6491234567', %w[64 9 123 4567]
      it_splits '64800123123', %w[64 800 123 123]
      it_splits '648001231234', %w[64 800 123 1234]
      it_splits '64508123123', %w[64 508 123 123]     # Toll-free 0508
      it_splits '645081231234', %w[64 508 123 1234]   # Toll-free 0508
      it_splits '6490012345', %w[64 900 123 45]       # Premium 0900 (5 digits)
      it_splits '64900123456', %w[64 900 123 456]     # Premium 0900 (6 digits)
    end

    describe 'Bhutan (Kingdom of)' do
      it_splits '9752972364', %w(975 2 972 364)
      it_splits '97516297236', %w(975 16 297 236)
      it_splits '97517297236', %w(975 17 297 236)
      it_splits '97577297236', %w(975 77 297 236)
    end

    describe 'Brunei Darussalam' do
      it_splits '6737932744', %w[673 7 932 744]
    end

    describe 'Burkina Faso' do
      it_splits '22667839323', ['226', false, '67', '83', '93', '23']
      it_splits '22601234567', ['226', false, '01', '23', '45', '67'] # 0 not removed.
    end

    describe 'Burundi' do
      it_splits '25712345678', ['257', false, '1234', '5678']
    end

    describe 'Cameroon' do
      it_splits '237276593812', ['237', false, '276', '59', '38', '12']
    end

    describe 'Cape Verde' do
      it_splits '2385494177', ['238', false, '549', '4177']
    end

    describe 'Central African Republic' do
      it_splits '23612345678', ['236', false, '1234', '5678']
    end

    describe 'Chad' do
      it_splits '23512345678', ['235', false, '1234', '5678']
    end

    describe 'Comoros' do
      it_splits '2693901234', ['269', false, '3901', '234']
      it_splits '2693401234', ['269', false, '3401', '234']
    end

    describe 'Congo' do
      it_splits '242123456789', ['242', false, '1234', '56789']
    end

    describe 'Cook Islands' do
      it_splits '68251475', ['682', false, '51', '475']
    end

    describe 'Costa Rica' do
      it_splits '50622345678', %w[506 2 234 5678]
    end

    describe "Côte d'Ivoire" do
      it_splits '2250107335518', %w[225 01 07 33 55 18]
      it_splits '2250237335518', %w[225 02 37 33 55 18]
    end

    describe 'Democratic Republic of Timor-Leste' do
      it_splits '6701742945', ['670', false, '174', '2945']
    end

    describe 'Democratic Republic of the Congo' do
      it_splits '243121995381', %w[243 12 199 5381]
    end

    describe 'Diego Garcia' do
      it_splits '2461234683', ['246', false, '123', '4683']
    end

    describe 'Djibouti' do
      it_splits '25349828978', ['253', false, '4982', '8978']
    end

    describe 'Ecuador' do
      it_splits '593220000000', %w[593 22 000 0000]
      it_splits '59322000000', %w[593 2 200 0000]
      it_splits '593230000000', %w[593 23 000 0000]
      it_splits '59323000000', %w[593 2 300 0000]
      it_splits '59324000000', %w[593 2 400 0000]
      it_splits '59325000000', %w[593 2 500 0000]
      it_splits '593260000000', %w[593 26 000 0000]
      it_splits '59327000000', %w[593 2 700 0000]
      it_splits '593270000000', %w[593 27 000 0000]
      it_splits '59330000000', %w[593 3 000 0000]
      it_splits '59340000000', %w[593 4 000 0000]
      it_splits '593440000000', %w[593 44 000 0000]
      it_splits '593450000000', %w[593 45 000 0000]
      it_splits '59345000000', %w[593 4 500 0000]
      it_splits '59346000000', %w[593 4 600 0000]
      it_splits '593470000000', %w[593 47 000 0000]
      it_splits '59352000000', %w[593 5 200 0000]
      it_splits '59353000000', %w[593 5 300 0000]
      it_splits '59362000000', %w[593 6 200 0000]
      it_splits '59372000000', %w[593 7 200 0000]
      it_splits '59373000000', %w[593 7 300 0000]
      it_splits '59374000000', %w[593 7 400 0000]
      it_splits '59376000000', %w[593 7 600 0000]
      it_splits '593900000000', %w[593 9 0000 0000]
    end

    describe 'Eritrea' do
      it_splits '2916537192', %w[291 6 537 192]
    end

    describe 'Ethiopia' do
      it_splits '251721233486', %w[251 72 123 3486]
    end

    describe 'Falkland Islands (Malvinas)' do
      it_splits '50014963', ['500', false, '14', '963']
    end

    describe 'Faroe Islands' do
      it_splits '298997986', ['298', false, '997', '986']
    end

    describe 'Fiji (Republic of)' do
      it_splits '6798668123', ['679', false, '866', '8123']
    end

    describe 'French Guiana (French Department of)' do
      it_splits '594594123456', %w[594 594 123 456]
    end

    describe "French Polynesia (Territoire français d'outre-mer)" do
      it_splits '68921988900', ['689', false, '21', '98', '89', '00']
    end

    describe 'Gabonese Republic' do
      it_splits '2411834375', %w[241 1 834 375]
      it_splits '24174012345', %w[241 74 01 23 45]
    end

    describe 'Gambia' do
      it_splits '2206683355', ['220', false, '668', '3355']
    end

    describe 'Greenland' do
      it_splits '299314185', %w[299 31 4185]
      it_splits '299691123', %w[299 691 123]
    end

    describe 'Guadeloupe (French Department of)' do
      it_splits '590590456789', %w[590 590 45 67 89]
    end

    describe 'Guatemala (Republic of)' do
      it_splits '50219123456789', %w[502 19 123 456 789]
      it_splits '50221234567', %w[502 2 123 4567]
    end

    describe 'Guinea' do
      it_splits '22430311234', %w[224 3031 12 34]
      it_splits '224662123456', %w[224 662 12 34 56]
    end

    describe 'Guinea-Bissau' do
      it_splits '245443837652', ['245', false, '44', '383', '7652']
    end

    describe 'Guyana' do
      it_splits '5922631234', %w[592 263 1234]
    end

    describe 'Honduras (Republic of)' do
      it_splits '50412961637', %w[504 12 961 637]
    end

    describe 'Iraq' do
      it_splits '96411234567', %w[964 1 123 4567]
      it_splits '96421113456', %w[964 21 113 456]
      it_splits '9647112345678', %w[964 71 1234 5678]
    end

    describe 'Jordan (Hashemite Kingdom of)' do
      it_splits '96280012345', %w[962 800 123 45]
      it_splits '96226201234', %w[962 2 620 1234]
      it_splits '962712345678', %w[962 7 1234 5678]
      it_splits '962746612345', %w[962 7 4661 2345]
      it_splits '96290012345', %w[962 900 123 45]
      it_splits '96285123456', %w[962 85 123 456]
      it_splits '96270123456', %w[962 70 123 456]
      it_splits '96262501456', %w[962 6250 1456]
      it_splits '96287901456', %w[962 8790 1456]
    end

    describe 'Kiribati (Republic of)' do
      it_splits '68634814527', ['686', false, '34814527']
    end

    describe "Democratic People's Republic of Korea" do
      it_splits '850212345', %w[850 2 123 45]
      it_splits '8502123456789', %w[850 2 123 456 789]
      it_splits '85023812356', %w[850 2 381 2356]
      # it_splits '85028801123456781256', %w(850 2 8801 1234 5678 1256)
      it_splits '8501911234567', %w[850 191 123 4567]
    end

    describe 'Kuwait (State of)' do
      it_splits '96523456789', ['965', false, '2345', '6789']
      it_splits '9651812345', ['965', false, '181', '2345']
      it_splits '96541234567', ['965', false, '4123', '4567']
    end

    describe "Lao People's Democratic Republic" do
      it_splits '85697831195', %w[856 97 831 195]
    end

    describe 'Latvia' do
      it_splits '37180123456', %w[371 801 234 56]
      it_splits '37163723456', %w[371 637 234 56]
      it_splits '37129412345', %w[371 294 123 45]
    end

    describe 'Lebanon' do
      it_splits '9611123456', %w[961 1 123 456]
      it_splits '9614123456', %w[961 4 123 456]
      it_splits '9613123456', %w[961 3 123 456]
      it_splits '96170123456', %w[961 70 123 456]
      it_splits '96190123456', %w[961 90 123 456]
      it_splits '96181123456', %w[961 81 123 456]
    end

    describe 'Lesotho' do
      it_splits '26623592495', ['266', false, '2359', '2495']
    end

    describe 'Liberia' do
      it_splits '23121234567', ['231', false, '2123', '4567']
      it_splits '2314123456', ['231', false, '4123', '456']
      it_splits '231771234567', ['231', false, '77', '123', '4567']
      it_splits '231886721596', ['231', false, '88', '672', '1596']
      it_splits '231886334605', ['231', false, '88', '633', '4605']
    end

    describe 'Libya' do
      it_splits '21820512345', %w[218 205 123 45]
      it_splits '21822123456', %w[218 22 123 456]
      it_splits '218211234456', %w[218 21 1234 456]
      it_splits '218911234456', %w[218 91 1234 456]
      it_splits '218931234456', %w[218 93 1234 456]
      it_splits '218941234456', %w[218 94 1234 456]
      it_splits '218951234456', %w[218 95 1234 456]
    end

    describe 'Madagascar' do
      it_splits '261202254716', %w[261 20 22 547 16]
      it_splits '261320254716', %w[261 32 02 547 16]
      it_splits '261330254716', %w[261 33 02 547 16]
      it_splits '261340254716', %w[261 34 02 547 16]
    end

    describe 'Malawi' do
      it_splits '2651725123', ['265', false, '1725', '123']
      it_splits '265213456789', ['265', false, '213', '456', '789']
      it_splits '2659123456', ['265', false, '9123', '456']
      it_splits '265991123456', ['265', false, '991', '123', '456']
    end

    describe 'Maldives (Republic of)' do
      it_splits '9606568279', %w[960 656 8279]
    end

    describe 'Mali' do
      it_splits '22379249349', ['223', false, '7924', '9349']
    end

    describe 'Marshall Islands (Republic of the)' do
      it_splits '6924226536', ['692', false, '422', '6536']
    end

    describe 'Martinique (French Department of)' do
      it_splits '596596123456', %w[596 596 12 34 56]
    end

    describe 'Mauritania' do
      it_splits '22212345678', ['222', false, '1234', '5678']
    end

    describe 'Mauritius' do
      it_splits '23059518919', ['230', false, '5', '951', '8919']
      it_splits '2302600070', ['230', false, '260', '0070']
    end

    describe 'Micronesia (Federated States of)' do
      it_splits '6911991754', ['691', false, '199', '1754']
    end

    describe 'Moldova' do
      it_splits '37380012345', %w[373 800 123 45]
      it_splits '37322123345', %w[373 22 123 345]
      it_splits '37324112345', %w[373 241 123 45]
      it_splits '37360512345', %w[373 605 123 45]
      it_splits '37380312345', %w[373 803 123 45]
    end

    describe 'Mongolia' do
      it_splits '9761112345', %w[976 11 123 45]
      it_splits '9761211234', %w[976 121 12 34]
      it_splits '97612112345', %w[976 121 12 345]
      it_splits '97670123456', %w[976 70 123 456]
      it_splits '97675123456', %w[976 75 123 456]
      it_splits '97688123456', %w[976 88 123 456]
      it_splits '97650123456', %w[976 50 123 456]
    end

    describe 'Mozambique' do
      it_splits '258600123456', %w[258 600 123 456]
      it_splits '25825112345', %w[258 251 123 45]
      it_splits '258821234456', %w[258 82 1234 456]
      it_splits '258712344567', %w[258 7 1234 4567]
    end

    describe 'Namibia' do
      it_splits '264675161324', %w[264 6751 613 24]
      it_splits '26467175890', %w[264 67 175 890]
      it_splits '26463088612345', %w[264 63 088 612 345]
      it_splits '264851234567', %w[264 85 1234 567]
      it_splits '264612993300', %w[264 61 2993 300]
      it_splits '264672993300', %w[264 67 2993 300]
      it_splits '26462123456', %w[264 62 123 456]
      it_splits '264622993300', %w[264 62 2993 300]
    end

    describe 'Nauru (Republic of)' do
      it_splits '6741288739', ['674', false, '128', '8739']
    end

    describe 'Nepal' do
      it_splits '97714345678', %w[977 1 434 5678]
      it_splits '97710123456', %w[977 10 123 456]
      it_splits '9779812345678', %w[977 98 1234 5678]
    end

    describe "New Caledonia (Territoire français d'outre-mer)" do
      it_splits '687747184', ['687', false, '747', '184']
    end

    describe 'Nicaragua' do
      it_splits '50512345678', %w[505 12 345 678]
    end

    describe 'Niger' do
      it_splits '22712345678', ['227', false, '1234', '5678']
    end

    describe 'Nigeria' do
      it_splits '23411231234', %w[234 1 123 1234]
      it_splits '23421231234', %w[234 2 123 1234]

      it_splits '23420123456', %w[234 20 123 456] # Area code 20 (7 digits)
      it_splits '234201234567', %w[234 20 123 4567] # Area code 20 (8 digits)

      it_splits '23445123456', %w[234 45 123 456] # Ogoja

      # mobile numbers
      it_splits '2347007661234', %w[234 700 766 1234]
      it_splits '2347017661234', %w[234 701 766 1234]
      it_splits '2347027661234', %w[234 702 766 1234]
      it_splits '2347037661234', %w[234 703 766 1234]
      it_splits '2347047661234', %w[234 704 766 1234]
      it_splits '2347057661234', %w[234 705 766 1234]
      it_splits '2347067661234', %w[234 706 766 1234]
      it_splits '2347077661234', %w[234 707 766 1234]
      it_splits '2347087661234', %w[234 708 766 1234]
      it_splits '2347097661234', %w[234 709 766 1234]

      it_splits '2348007661234', %w[234 800 766 1234]
      it_splits '2348017661234', %w[234 801 766 1234]
      it_splits '2348027661234', %w[234 802 766 1234]
      it_splits '2348037661234', %w[234 803 766 1234]
      it_splits '2348047661234', %w[234 804 766 1234]
      it_splits '2348057661234', %w[234 805 766 1234]
      it_splits '2348067661234', %w[234 806 766 1234]
      it_splits '2348077661234', %w[234 807 766 1234]
      it_splits '2348087661234', %w[234 808 766 1234]
      it_splits '2348097661234', %w[234 809 766 1234]

      it_splits '2349007661234', %w[234 900 766 1234]
      it_splits '2349017661234', %w[234 901 766 1234]
      it_splits '2349027661234', %w[234 902 766 1234]
      it_splits '2349037661234', %w[234 903 766 1234]
      it_splits '2349047661234', %w[234 904 766 1234]
      it_splits '2349057661234', %w[234 905 766 1234]
      it_splits '2349067661234', %w[234 906 766 1234]
      it_splits '2349077661234', %w[234 907 766 1234]
      it_splits '2349087661234', %w[234 908 766 1234]
      it_splits '2349097661234', %w[234 909 766 1234]

      it_splits '2349107661234', %w[234 910 766 1234]
      it_splits '2349117661234', %w[234 911 766 1234]
      it_splits '2349127661234', %w[234 912 766 1234]
      it_splits '2349137661234', %w[234 913 766 1234]
      it_splits '2349147661234', %w[234 914 766 1234]
      it_splits '2349157661234', %w[234 915 766 1234]
      it_splits '2349167661234', %w[234 916 766 1234]
      it_splits '2349177661234', %w[234 917 766 1234]
      it_splits '2349187661234', %w[234 918 766 1234]
      it_splits '2349197661234', %w[234 919 766 1234]

      it_splits '2348107661234', %w[234 810 766 1234]
      it_splits '2348117661234', %w[234 811 766 1234]
      it_splits '2348127661234', %w[234 812 766 1234]
      it_splits '2348137661234', %w[234 813 766 1234]
      it_splits '2348147661234', %w[234 814 766 1234]
      it_splits '2348157661234', %w[234 815 766 1234]
      it_splits '2348167661234', %w[234 816 766 1234]
      it_splits '2348177661234', %w[234 817 766 1234]
      it_splits '2348187661234', %w[234 818 766 1234]
      it_splits '2348197661234', %w[234 819 766 1234]
    end

    describe 'Niue' do
      it_splits '6834002', ['683', false, '4002']
      it_splits '6838884012', ['683', false, '888', '4012'] # Mobile
    end

    describe 'Palau (Republic of)' do
      it_splits '6804873653', ['680', false, '487', '3653']
    end

    describe 'Panama (Republic of)' do
      it_splits '5078001234', %w[507 800 1234]
      it_splits '50761234567', %w[507 6 123 4567]
      it_splits '5072123456', %w[507 2 123 456]
    end

    describe 'Papua New Guinea' do
      it_splits '6753123567', %w[675 3 123 567]
      it_splits '6751801234', %w[675 180 1234]
      it_splits '67580123456', %w[675 80 123 456]
      it_splits '67591123456', %w[675 91 123 456]
      it_splits '6751612345', %w[675 16 123 45]
      it_splits '67518412345678', %w[675 184 1234 5678]
      it_splits '67517012', %w[675 170 12]
      it_splits '6751891', %w[675 189 1]
      it_splits '6752701234', %w[675 270 1234]
      it_splits '6752751234', %w[675 275 1234]
      it_splits '67527912', %w[675 279 12]
      it_splits '67511512345678', %w[675 115 1234 5678]
      it_splits '67574123456', %w[675 74 123 456]
      it_splits '67573123456', %w[675 731 23 456]
      it_splits '67577301234', %w[675 7730 1 234]
    end

    describe 'Reunion / Mayotte (new)' do
      it_splits '262594399265', %w[262 594 39 92 65]
    end

    describe 'Saint Helena' do
      it_splits '29022158', ['290', false, '22', '158'] # Jamestown
      it_splits '29051234', ['290', false, '51', '234'] # Mobile
    end

    describe 'Saint Pierre and Miquelon (Collectivité territoriale de la République française)' do
      it_splits '508418826', ['508', false, '418', '826']
    end

    describe 'Samoa (Independent State of)' do
      it_splits '685800123', ['685', false, '800', '123']
      it_splits '68561123', ['685', false, '61', '123']
      it_splits '6857112345', ['685', false, '711', '2345']
      it_splits '6857212345', ['685', false, '721', '2345']
      it_splits '685830123', ['685', false, '830', '123']
      it_splits '685601234', ['685', false, '601', '234']
      it_splits '6858412345', ['685', false, '841', '2345']
    end

    describe 'San Marino' do
      it_splits '378800123', ['378', false, '800', '123']
      it_splits '3788001234567', ['378', false, '800', '123', '4567']
      it_splits '378012345', ['378', false, '012', '345']
      it_splits '3780123456789', ['378', false, '012', '345', '6789']
      it_splits '378512345', ['378', false, '512', '345']
      it_splits '3785123456789', ['378', false, '512', '345', '6789']
    end

    describe 'Saudi Arabia (Kingdom of)' do
      it_splits '9660208528423', %w[966 020 852 8423] # Fixed
      it_splits '966506306201',  %w[966 50 630 6201]  # NDC Mobile
      it_splits '966112345678',  %w[966 11 234 5678]  # NDC Region
      it_splits '9668001234567', %w[966 800 123 4567] # Toll Free
      it_splits '966920012345',  %w[966 9200 12345]   # Univeral Access
    end

    describe 'Senegal' do
      it_splits '221123456789', ['221', false, '1234', '56789']
    end

    describe 'Serbia' do
      it_splits '38180012345', %w[381 800 123 45]
      it_splits '3811012345', %w[381 10 123 45]
      it_splits '38110123456', %w[381 10 123 456]
      it_splits '38111123456', %w[381 11 123 456]
      it_splits '381111234567', %w[381 11 123 4567]
      it_splits '381721234567', %w[381 72 123 4567]
      it_splits '38160123', %w[381 60 123]
      it_splits '381601234567', %w[381 60 123 4567]
      it_splits '38142123456', %w[381 42 123 456]
      it_splits '38191234567', %w[381 9 123 4567]
      it_splits '38160123', %w[381 60 123]
      it_splits '381601234567890', %w[381 60 123 456 7890]
      it_splits '38170123456', %w[381 70 123 456]
      it_splits '38163123456', %w[381 63 123 456]
    end

    describe 'Sierra Leone' do
      it_splits '23264629769', %w[232 64 629 769]
    end

    describe 'Solomon Islands' do
      it_splits '67754692', ['677', false, '54', '692']
      it_splits '6777546921', ['677', false, '7546', '921']
    end

    describe 'Somalia' do
      it_splits '252103412345', %w[252 1034 123 45]
      it_splits '2521313123', %w[252 1313 123]
      it_splits '2521601234', %w[252 160 12 34]
      it_splits '25250012345', %w[252 500 123 45]
      it_splits '252612345678', %w[252 61 234 5678] # Hormuud
      it_splits '252622345678', %w[252 62 234 5678] # Somtel Mogadishu
      it_splits '252634000613', %w[252 63 400 0613] # Telesom
      it_splits '252642345678', %w[252 64 234 5678] # Hormuud
      it_splits '252652345678', %w[252 65 234 5678] # Somtel
      it_splits '252662345678', %w[252 66 234 5678] # Somtel Puntland
      it_splits '252672345678', %w[252 67 234 5678] # Nationlink Mogadishu
      it_splits '252682345678', %w[252 68 234 5678] # Nationlink Mogadishu
      it_splits '252692345678', %w[252 69 234 5678] # Nationlink
      it_splits '252902345678', %w[252 90 234 5678] # Golis
    end

    describe 'Suriname (Republic of)' do
      it_splits '597958434', ['597', false, '958', '434']

      it_splits  '597212345',  ['597', false, '212', '345']
      it_splits  '5976123456', ['597', false, '612', '3456']
    end

    describe 'Swaziland' do
      it_splits '26822071234', ['268', false, '2207', '1234']
      it_splits '2685501234', ['268', false, '550', '1234']
    end

    describe 'Syrian Arab Republic' do
      it_splits '963111234567', %w[963 11 123 4567]
      it_splits '963311234567', %w[963 31 123 4567]
      it_splits '96315731234', %w[963 15 731 234]
      it_splits '963912345678', %w[963 9 1234 5678]
    end

    describe 'Taiwan' do
      it_splits '886212345678', %w[886 2 1234 5678]
      it_splits '88631234567', %w[886 3 123 4567]
      it_splits '88651234567', %w[886 5 123 4567]
      it_splits '88661234567', %w[886 6 123 4567]
      it_splits '88671234567', %w[886 7 123 4567]
      it_splits '88633123456', %w[886 3 312 3456]
      it_splits '88637123456', %w[886 37 12 3456]
      it_splits '88682712345', %w[886 82 71 2345]
      it_splits '886801123123', %w[886 801 123 123]
      it_splits '88689712345', %w[886 89 71 2345]
      it_splits '88682672345', %w[886 826 7 2345]
      it_splits '88683672345', %w[886 836 7 2345]
      it_splits '88641212345', %w[886 4 121 2345]
      it_splits '886412123456', %w[886 4 1212 3456]
      it_splits '886491234567', %w[886 49 123 4567]
      it_splits '886901234567', %w[886 901 234 567]
    end

    describe 'Togolese Republic' do
      it_splits '22812345678', ['228', false, '1234', '5678']
    end

    describe 'Tajikistan' do
      it_splits '992313012345', %w[992 3130 123 45]
      it_splits '992331700123', %w[992 331700 123]
      it_splits '992372123345', %w[992 372 123 345]
      it_splits '992505123456', %w[992 505 123 456]
      it_splits '992973123456', %w[992 973 123 456]
      it_splits '992474456123', %w[992 474 456 123]
    end

    describe 'Tokelau' do
      it_splits '6901371', %w[690 1 371]
    end

    describe 'Tonga (Kingdom of)' do
      it_splits '67620123', ['676', false, '20', '123']
      it_splits '67684123', ['676', false, '84', '123']
      it_splits '6767712345', ['676', false, '77', '123', '45']
      it_splits '6768912345', ['676', false, '89', '123', '45']
    end

    describe 'Tuvalu' do
      it_splits '68820123', ['688', false, '20123'] # Funafuti
      it_splits '688901234', ['688', false, '90', '1234'] # Mobile, 2G
      it_splits '6887012345', ['688', false, '70', '12345'] # Mobile, 3G
      it_splits '6887112345', ['688', false, '71', '12345'] # Mobile, 4G
    end

    describe 'Turkmenistan' do
      it_splits '99312456789', %w[993 12 456 789]
      it_splits '99313145678', %w[993 131 456 78]
      it_splits '99313924567', %w[993 1392 4567]
      it_splits '99361234567', %w[993 6 123 4567]
    end

    describe 'Ukraine' do
      it_splits '380800123456', %w[380 800 123 456]
      it_splits '380312123456', %w[380 312 123 456]
      it_splits '380320123456', %w[380 32 0123 456]
      it_splits '380325912345', %w[380 3259 123 45]
      it_splits '380326061234', %w[380 32606 1234]
      it_splits '380391234567', %w[380 39 123 45 67]
      it_splits '380501234567', %w[380 50 123 45 67]
      it_splits '380631234567', %w[380 63 123 45 67]
      it_splits '380661234567', %w[380 66 123 45 67]
      it_splits '380671234567', %w[380 67 123 45 67]
      it_splits '380681234567', %w[380 68 123 45 67]
      it_splits '380911234567', %w[380 91 123 45 67]
      it_splits '380921234567', %w[380 92 123 45 67]
      it_splits '380931234567', %w[380 93 123 45 67]
      it_splits '380731234567', %w[380 73 123 45 67]
      it_splits '380941234567', %w[380 94 123 45 67]
      it_splits '380951234567', %w[380 95 123 45 67]
      it_splits '380961234567', %w[380 96 123 45 67]
      it_splits '380971234567', %w[380 97 123 45 67]
      it_splits '380981234567', %w[380 98 123 45 67]
      it_splits '380991234567', %w[380 99 123 45 67]
    end

    describe 'United Arab Emirates' do
      it_splits '97180012', %w[971 800 12]
      it_splits '971800123456789', %w[971 800 12 345 6789]
      it_splits '97180012345678', %w[971 800 12 345 678]
      it_splits '9718001234567', %w[971 800 12 345 67]
      it_splits '97121234567', %w[971 2 123 4567]
      it_splits '971506412345', %w[971 50 641 2345]
      it_splits '971531234567', %w[971 53 123 4567]
      it_splits '971600641234', %w[971 600 641 234]
      it_splits '971500641234', %w[971 500 641 234]
      it_splits '971200641234', %w[971 200 641 234]
      it_splits '971549999999', %w[971 54 999 9999]
      it_splits '971589999999', %w[971 58 999 9999]
    end

    describe 'Uruguay (Eastern Republic of)' do
      it_splits '59880012345', %w[598 800 123 45]
      it_splits '59820123456', %w[598 2 012 3456]
      it_splits '59821123456', %w[598 21 123 456]
      it_splits '59890912345', %w[598 909 123 45]
      it_splits '59893123456', %w[598 93 123 456]
      it_splits '59890812345', %w[598 908 123 45]
      it_splits '59880512345', %w[598 805 123 45]
    end

    describe 'Uzbekistan (Republic of)' do
      it_splits '998433527869', %w[998 43 352 7869]
    end

    describe 'Vanuatu (Republic of)' do
      it_splits '67889683', ['678', false, '89', '683']
    end

    describe 'Wallis and Futuna' do
      it_splits '681721234', ['681', false, '72', '12', '34']
      it_splits '681821234', ['681', false, '82', '12', '34'] # Mobile
    end

    describe 'Yemen' do
      it_splits '9671234567', %w[967 1 234 567]
      it_splits '96712345678', %w[967 1 234 5678]
      it_splits '9677234567', %w[967 7 234 567]
      it_splits '967771234567', %w[967 77 123 4567]
      it_splits '967581234', %w[967 58 1234]
    end

    describe 'Zimbabwe' do
      it_splits  '2632582123456', %w[263 2582 123 456]
      it_splits  '2632582123', %w[263 2582 123]
      it_splits  '263147123456', %w[263 147 123 456]
      it_splits  '263147123', %w[263 147 123]
      it_splits  '263270123456', %w[263 270 123 456]
      it_splits  '26327012345', %w[263 270 123 45]
      it_splits  '2638612354567', %w[263 86 1235 4567]

      # mobile numbers (see http://www.itu.int/dms_pub/itu-t/oth/02/02/T02020000E90002PDFE.pdf, Table 4, Page 25)
      %w[71 73 77 78].each do |prefix|
        number = "263#{prefix}2345678"
        it_splits number, ['263', prefix, '234', '5678']
      end
    end

    describe 'Universal International Freephone' do
      it_splits '80012345678', ['800', false, '12345678']
    end

    describe 'Shared-Cost Service' do
      it_splits '80812345678', ['808', false, '12345678']
    end
  end
end
