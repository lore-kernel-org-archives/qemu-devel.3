Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F8F606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cQ71BU7c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY4gD-0001qn-16; Mon, 30 Nov 2026 11:56:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY4g6-0001lF-8K
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:56:35 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY4g3-0007jY-IO
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:56:34 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so48104705e9.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 08:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796057789; x=1796662589; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=nqmjnxeXD4/jvXwZ2JO0Blbd5rcd/AOFajk6Y90lOLY=;
 b=cQ71BU7ccM3qvCKCbvHNadfO1dWwtD3S1j7xIfU6f9+6D67AY7IBHOWT2bsEfdUtAx
 8lZ+BWckPY2o2pel/aVY6MRWi8T6y7LNC22I/p1zyZifhMbrVjXuLmtOgEhuwpjVyyfI
 hqcgsIpquShHGBaZi1CPdsHARMhFrv2chAbkQzN2Hba7b2ZaY9vn1b7Yhk3aw5XkJGF8
 TSNk4z4mKhg72rLmHbOtT6EBSFHGi4nTa9IM7PyysrRVZ7AdhusoUNqEF2SR6yh5ENfh
 +U/oZLto67KeIJTTbXx8yLrCTrZFVHF8c8l220J4yFyPIQ0OjYp07n3/tZCCssrRwGEO
 CugQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057789; x=1796662589;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nqmjnxeXD4/jvXwZ2JO0Blbd5rcd/AOFajk6Y90lOLY=;
 b=zo0d0F5ANAor8gxbuOHn4kstQJpq5P6d5Ufwd93aXyI6+G+EDhaJbOrQR1Un2wN9v0
 K2eu+NmuKFpZCkgUm6uup++Pd3PLiUQe4C3sugBnh1IYINieonO6oSq+6bev9mDhQKZa
 9QUNl7CPZGHsCNy5ccgFVucfhSX4grdhfaD5r3E6v1lomJddrjjGPI6nJnRuk8A5lhCa
 MPssAafx7JfC8SPcnQZYFsg3NVsxKWbCeNKvlb3mAJh0DLfu7ap7YXuhLWX4Xg/3N3Ec
 2lNMBBtDZWICRpKc1+YmDuGO1JjdaJ5cDV6SPfoeIwQvEcUXiu4joKcgtx1uAwlXrw0h
 Bssg==
X-Forwarded-Encrypted: i=1;
 AL+hErHy+OZGilBK9ktmZecxwIBbXcnOsxZpXvyolyOTBN0ASdGzsRKiSt585XR8xuev6/qi3Nj4viM7w34h@nongnu.org
X-Gm-Message-State: APuU4Z+lQ49hmZSeMd5cLFVdPwj5I68FiAJ89XC7VcVtETXFq9O1m2bF
 Pg8K+2lCWnw67bFnDn4M6JwCDAYIj/raQOKJQRDkJJr0T5+q0dRfILONvddGY2Eftcc=
X-Gm-Gg: AZFdTZf5WI23spOWmCUWl2n9sf+ffUTdvm6/cCP4EmYPojEnuZ4RFQyMzPhOYhaUzaR
 5bGodpSajUUdP0NUbm+mihtXevw370ddNwJ5756u60CGZwMox3SAWk4Vn1Qv0O14qger2KIvZ8y
 Q+e2fv9pGuuC20qolEi6l6/oJrk4hOQm3US4EZ+T3f4A1YGKinuvB4m3pU6UchBI8KXMpC+dsg6
 ZxEEwbYB9g2Ig0zccTGB9BmMkSn4h4PDS3Ca9ahDZopA5IkM6tPglGllAaEqSXn3ga/LWmyPeJS
 Dhmz1zJ7f96PauYJ0om5lGxujPkBsMHF5oCAQxkgJym9vPu/FWLmCBW3NdUVFPgYe1zZnDGS9/L
 zEk2hdOoY+ALrdc0aS/aK6674PBViFie1UZ+LhZ/LuXPlpSEmYUkOCk4TjU1ZtFLwi9AWAfZpmB
 l5c1YVZA0ggCTnBmT5PhtS1e9GmEuyOB+ut/0MbUOtFobFTy9RbcqKjTRZB6vfSYbQxwelNgEpn
 TZ7yKDzekX5rlosEZrhWQMJ24Y7+6V3ZAQQRWDwkuciPcU8puyiZuYTW4HgrjvXOZmcSXW7datL
 Zh8N0fVC5H+6DVx/9H4ehL5AhIBm
X-Received: by 2002:a05:600c:3e0e:b0:4bb:6a5a:783d with SMTP id
 5b1f17b1804b1-4bb88929c63mr617690165e9.18.1796057789404; 
 Mon, 30 Nov 2026 08:56:29 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a12acsm964132035e9.8.2026.11.30.08.56.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 08:56:28 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 888C95F819;
 Mon, 30 Nov 2026 16:56:27 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,  qemu-devel@nongnu.org,
 qemu-arm@nongnu.org,  Daniel P . =?utf-8?Q?Berrang=C3=A9?=
 <berrange@redhat.com>,  Peter
 Maydell <peter.maydell@linaro.org>,  Strahinja Jankovic
 <strahinja.p.jankovic@gmail.com>,  Niek Linnenbank
 <nieklinnenbank@gmail.com>,  Paolo Bonzini <pbonzini@redhat.com>,  Thomas
 Huth <thuth@redhat.com>
Subject: Re: [PATCH for-11.2] tests/functional: skip tests using deleted
 Armbian package
In-Reply-To: <47c3dbf6-22d7-48c1-aace-888d58558252@oss.qualcomm.com> (Pierrick
 Bouvier's message of "Mon, 30 Nov 2026 08:46:46 -0800")
References: <20261130162700.3580719-1-brian.cain@oss.qualcomm.com>
 <47c3dbf6-22d7-48c1-aace-888d58558252@oss.qualcomm.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Mon, 30 Nov 2026 16:56:27 +0000
Message-ID: <87tsky45s4.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x335.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com> writes:

> On 11/30/2026 8:27 AM, Brian Cain wrote:
>> Link: https://lore.kernel.org/qemu-devel/20261123170050.4166517-4-berran=
ge@redhat.com/
>> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
>> ---
>>  tests/functional/arm/test_bpim2u.py     | 22 ++++++++++++++--------
>>  tests/functional/arm/test_cubieboard.py | 15 ++++++++++-----
>>  tests/functional/arm/test_orangepi.py   | 19 ++++++++++++-------
>>  tests/functional/arm/test_replay.py     | 10 +++++++---
>>  4 files changed, 43 insertions(+), 23 deletions(-)
>>=20
>> diff --git a/tests/functional/arm/test_bpim2u.py b/tests/functional/arm/=
test_bpim2u.py
>> index e6fd80ae9d0..81591346bb0 100755
>> --- a/tests/functional/arm/test_bpim2u.py
>> +++ b/tests/functional/arm/test_bpim2u.py
>> @@ -5,6 +5,8 @@
>>  #
>>  # SPDX-License-Identifier: GPL-2.0-or-later
>>=20=20
>> +from unittest import skip
>> +
>>  from qemu_test import LinuxKernelTest, exec_command_and_wait_for_pattern
>>  from qemu_test import Asset, interrupt_interactive_console_until_pattern
>>  from qemu_test import skipBigDataTest
>> @@ -13,7 +15,8 @@
>>=20=20
>>  class BananaPiMachine(LinuxKernelTest):
>>=20=20
>> -    ASSET_DEB =3D Asset(
>> +    # Keep this out of asset precaching while the dependent tests are s=
kipped.
>> +    ARMBIAN_DEB =3D Asset(
>>          ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
>>           'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
>>           'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
>> @@ -35,13 +38,14 @@ class BananaPiMachine(LinuxKernelTest):
>>           'openwrt-22.03.3-sunxi-cortexa7-sinovoip_bananapi-m2-ultra-ext=
4-sdcard.img.gz'),
>>          '5b41b4e11423e562c6011640f9a7cd3bdd0a3d42b83430f7caa70a432e6cd8=
2c')
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_arm_bpim2u(self):
>>          self.set_machine('bpim2u')
>>          kernel_path =3D self.archive_extract(
>> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi=
')
>> +            self.ARMBIAN_DEB, member=3D'boot/vmlinuz-6.6.44-current-sun=
xi')
>>          dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/'
>>                      'sun8i-r40-bananapi-m2-ultra.dtb')
>> -        dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_=
path)
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_DEB, member=3Ddt=
b_path)
>>=20=20
>>          self.vm.set_console()
>>          kernel_command_line =3D (self.KERNEL_COMMON_COMMAND_LINE +
>> @@ -54,13 +58,14 @@ def test_arm_bpim2u(self):
>>          console_pattern =3D 'Kernel command line: %s' % kernel_command_=
line
>>          self.wait_for_console_pattern(console_pattern)
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_arm_bpim2u_initrd(self):
>>          self.set_machine('bpim2u')
>>          kernel_path =3D self.archive_extract(
>> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi=
')
>> +            self.ARMBIAN_DEB, member=3D'boot/vmlinuz-6.6.44-current-sun=
xi')
>>          dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/'
>>                      'sun8i-r40-bananapi-m2-ultra.dtb')
>> -        dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_=
path)
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_DEB, member=3Ddt=
b_path)
>>          initrd_path =3D self.uncompress(self.ASSET_INITRD)
>>=20=20
>>          self.vm.set_console()
>> @@ -84,16 +89,17 @@ def test_arm_bpim2u_initrd(self):
>>          # Wait for VM to shut down gracefully
>>          self.vm.wait()
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_arm_bpim2u_gmac(self):
>>          self.set_machine('bpim2u')
>>          self.require_netdev('user')
>>=20=20
>> -        deb_path =3D self.ASSET_DEB.fetch()
>> +        deb_path =3D self.ARMBIAN_DEB.fetch()
>>          kernel_path =3D self.archive_extract(
>> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi=
')
>> +            self.ARMBIAN_DEB, member=3D'boot/vmlinuz-6.6.44-current-sun=
xi')
>>          dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/'
>>                      'sun8i-r40-bananapi-m2-ultra.dtb')
>> -        dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_=
path)
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_DEB, member=3Ddt=
b_path)
>>          rootfs_path =3D self.uncompress(self.ASSET_ROOTFS)
>>          image_pow2ceil_expand(rootfs_path)
>>=20=20
>> diff --git a/tests/functional/arm/test_cubieboard.py b/tests/functional/=
arm/test_cubieboard.py
>> index eeafc26f90d..de0e5dbd0d3 100755
>> --- a/tests/functional/arm/test_cubieboard.py
>> +++ b/tests/functional/arm/test_cubieboard.py
>> @@ -4,6 +4,8 @@
>>  #
>>  # SPDX-License-Identifier: GPL-2.0-or-later
>>=20=20
>> +from unittest import skip
>> +
>>  from qemu_test import LinuxKernelTest, Asset, exec_command_and_wait_for=
_pattern
>>  from qemu_test import interrupt_interactive_console_until_pattern
>>  from qemu_test import skipBigDataTest
>> @@ -12,7 +14,8 @@
>>=20=20
>>  class CubieboardMachine(LinuxKernelTest):
>>=20=20
>> -    ASSET_DEB =3D Asset(
>> +    # Keep this out of asset precaching while the dependent tests are s=
kipped.
>> +    ARMBIAN_DEB =3D Asset(
>>          ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
>>           'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
>>           'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
>> @@ -35,13 +38,14 @@ class CubieboardMachine(LinuxKernelTest):
>>           'openwrt-22.03.2-sunxi-cortexa8-cubietech_a10-cubieboard-ext4-=
sdcard.img.gz'),
>>          '94b5ecbfbc0b3b56276e5146b899eafa2ac5dc2d08733d6705af9f144f39f5=
54')
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_arm_cubieboard_initrd(self):
>>          self.set_machine('cubieboard')
>>          kernel_path =3D self.archive_extract(
>> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi=
')
>> +            self.ARMBIAN_DEB, member=3D'boot/vmlinuz-6.6.44-current-sun=
xi')
>>          dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>>                      'sun4i-a10-cubieboard.dtb')
>> -        dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_=
path)
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_DEB, member=3Ddt=
b_path)
>>          initrd_path =3D self.uncompress(self.ASSET_INITRD)
>>=20=20
>>          self.vm.set_console()
>> @@ -66,13 +70,14 @@ def test_arm_cubieboard_initrd(self):
>>          # Wait for VM to shut down gracefully
>>          self.vm.wait()
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_arm_cubieboard_sata(self):
>>          self.set_machine('cubieboard')
>>          kernel_path =3D self.archive_extract(
>> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi=
')
>> +            self.ARMBIAN_DEB, member=3D'boot/vmlinuz-6.6.44-current-sun=
xi')
>>          dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>>                      'sun4i-a10-cubieboard.dtb')
>> -        dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_=
path)
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_DEB, member=3Ddt=
b_path)
>>=20=20
>>          rootfs_path =3D self.uncompress(self.ASSET_SATA_ROOTFS)
>>=20=20
>> diff --git a/tests/functional/arm/test_orangepi.py b/tests/functional/ar=
m/test_orangepi.py
>> index c9cfdbd67aa..b3926bd072c 100755
>> --- a/tests/functional/arm/test_orangepi.py
>> +++ b/tests/functional/arm/test_orangepi.py
>> @@ -6,6 +6,7 @@
>>  # SPDX-License-Identifier: GPL-2.0-or-later
>>=20=20
>>  import shutil
>> +from unittest import skip
>>=20=20
>>  from qemu_test import LinuxKernelTest, exec_command_and_wait_for_pattern
>>  from qemu_test import Asset, interrupt_interactive_console_until_pattern
>> @@ -15,7 +16,8 @@
>>=20=20
>>  class OrangePiMachine(LinuxKernelTest):
>>=20=20
>> -    ASSET_DEB =3D Asset(
>> +    # Keep this out of asset precaching while the dependent tests are s=
kipped.
>> +    ARMBIAN_DEB =3D Asset(
>>          ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
>>           'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
>>           'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
>> @@ -47,13 +49,14 @@ class OrangePiMachine(LinuxKernelTest):
>>           'evbarm-earmv7hf/binary/gzimg/armv7.img.gz'),
>>          '20d3e07dc057e15c12452620e90ecab2047f0f7940d9cba8182ebc79592717=
7f')
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_arm_orangepi(self):
>>          self.set_machine('orangepi-pc')
>>          kernel_path =3D self.archive_extract(
>> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi=
')
>> +            self.ARMBIAN_DEB, member=3D'boot/vmlinuz-6.6.44-current-sun=
xi')
>>          dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>>                      'sun8i-h3-orangepi-pc.dtb')
>> -        dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_=
path)
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_DEB, member=3Ddt=
b_path)
>>=20=20
>>          self.vm.set_console()
>>          kernel_command_line =3D (self.KERNEL_COMMON_COMMAND_LINE +
>> @@ -66,13 +69,14 @@ def test_arm_orangepi(self):
>>          console_pattern =3D 'Kernel command line: %s' % kernel_command_=
line
>>          self.wait_for_console_pattern(console_pattern)
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_arm_orangepi_initrd(self):
>>          self.set_machine('orangepi-pc')
>>          kernel_path =3D self.archive_extract(
>> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi=
')
>> +            self.ARMBIAN_DEB, member=3D'boot/vmlinuz-6.6.44-current-sun=
xi')
>>          dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>>                      'sun8i-h3-orangepi-pc.dtb')
>> -        dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_=
path)
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_DEB, member=3Ddt=
b_path)
>>          initrd_path =3D self.uncompress(self.ASSET_INITRD)
>>=20=20
>>          self.vm.set_console()
>> @@ -96,14 +100,15 @@ def test_arm_orangepi_initrd(self):
>>          # Wait for VM to shut down gracefully
>>          self.vm.wait()
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_arm_orangepi_sd(self):
>>          self.set_machine('orangepi-pc')
>>          self.require_netdev('user')
>>          kernel_path =3D self.archive_extract(
>> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi=
')
>> +            self.ARMBIAN_DEB, member=3D'boot/vmlinuz-6.6.44-current-sun=
xi')
>>          dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>>                      'sun8i-h3-orangepi-pc.dtb')
>> -        dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_=
path)
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_DEB, member=3Ddt=
b_path)
>>          rootfs_path =3D self.uncompress(self.ASSET_ROOTFS)
>>          image_pow2ceil_expand(rootfs_path)
>>=20=20
>> diff --git a/tests/functional/arm/test_replay.py b/tests/functional/arm/=
test_replay.py
>> index ee61f475930..9de6750be3c 100755
>> --- a/tests/functional/arm/test_replay.py
>> +++ b/tests/functional/arm/test_replay.py
>> @@ -4,6 +4,8 @@
>>  #
>>  # SPDX-License-Identifier: GPL-2.0-or-later
>>=20=20
>> +from unittest import skip
>> +
>>  from qemu_test import Asset
>>  from replay_kernel import ReplayKernelBase
>>=20=20
>> @@ -23,7 +25,8 @@ def test_virt(self):
>>          console_pattern =3D 'VFS: Cannot open root device'
>>          self.run_rr(kernel_path, kernel_command_line, console_pattern, =
shift=3D1)
>>=20=20
>> -    ASSET_CUBIE_KERNEL =3D Asset(
>> +    # Keep this out of asset precaching while the dependent test is ski=
pped.
>> +    ARMBIAN_CUBIE_KERNEL =3D Asset(
>>          ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
>>           'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
>>           'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
>> @@ -34,11 +37,12 @@ def test_virt(self):
>>           '2eb0a73b5d5a28df3170c546ddaaa9757e1e0848/rootfs/arm/rootfs-ar=
mv5.cpio.gz'),
>>          '334b8d256db67a3f2b3ad070aa08b5ade39624e0e7e35b02f4359a577bc8f3=
9b')
>>=20=20
>> +    @skip("Armbian 6.6.44 package is no longer available")
>>      def test_cubieboard(self):
>>          self.set_machine('cubieboard')
>> -        kernel_path =3D self.archive_extract(self.ASSET_CUBIE_KERNEL,
>> +        kernel_path =3D self.archive_extract(self.ARMBIAN_CUBIE_KERNEL,
>>              member=3D'boot/vmlinuz-6.6.44-current-sunxi')
>> -        dtb_path =3D self.archive_extract(self.ASSET_CUBIE_KERNEL,
>> +        dtb_path =3D self.archive_extract(self.ARMBIAN_CUBIE_KERNEL,
>>              member=3D'usr/lib/linux-image-6.6.44-current-sunxi/sun4i-a1=
0-cubieboard.dtb')
>>          initrd_path =3D self.uncompress(self.ASSET_CUBIE_INITRD)
>>=20=20
>
> I cached the asset at:
> https://github.com/p-b-o/qemu-tests-cache/releases/download/cache/
> d960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78.deb
>
> I'll let the tests folks see if they want to use it, or update to
> another location.

We should either update the tests to use an available package or drop
the tests completely. It looks like Armbian is still going so it would
at least be worth trying their trixie images.=20

>
> Regards,
> Pierrick

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

