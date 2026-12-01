Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE862606A6A4
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WKGKPQFy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQbn-0007TG-Us; Tue, 01 Dec 2026 11:21:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYQbi-0007Ro-QP
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:21:30 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYQbe-00086h-Cc
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:21:30 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so110066295e9.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796142082; x=1796746882; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=03yK+MsjMqIR06ikvzMOd+XkEhRLSA9wFcQKVd3oUVM=;
 b=WKGKPQFysXkrtwUwu4pcaxJ2DkZvUDvZ0UeAbWkd8j3lc0cUsZ0AW7HAN1YIXy2c3M
 KRAniCB/XscFJ7BfN8tBSkQoFpHr/qcxYYGnoV4O64oyewMeyCtMo/KysrK0qpbN6fFQ
 6bgz1VFwjlLWhZGVPxHNDml0Nol+c7f7q3f/6OiTz7DWMqOmIghhc/qg7p/pkgN/6yYd
 QRbO+nvja0Vnkw5/lUn4KXHKltA5G6cH12jvzb7yvkxb0uXT43+NF8kzr6VAbPjvsVhy
 aNV8WvcXvbzcv3ylGK2JfKfF64FEnSbbSo6cyNkC96nSiHqijlPpKyHLsIz6suTf8rBS
 gHPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796142082; x=1796746882;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=03yK+MsjMqIR06ikvzMOd+XkEhRLSA9wFcQKVd3oUVM=;
 b=TbHXxMa5bix/390aCsYjjFjTWHGjIkG0E1px0CPdW6Beo8fZpedYHUBJwt+btXqcFd
 Td6bym6jedSBcJJYRk1T00wr2kXW5eqbnh9SFu/Da1gDCKmi3tbt2qwiNj7/mUpWa6fF
 nDRBqSDVggdR+79P5+2bpPELS76KM4JCk+NRAzbLxocT4wUxA8RdW8LopME/eJKiNHcq
 PH1vxnTXhFayb1B0k8aNc72hdkPwyS+j6KCQnfy9WX4REBHhOFwfTm5C+767u+rqDv88
 EFug8jkzvKdXlxNOFxXIa0nkqDLVqMxfGIyna92SquW8Ol+YePFStiYnjqqwbytQwwdp
 PDIA==
X-Gm-Message-State: APuU4Z+Yhlq4OzkaP4Dt7CgjkXT1UjKTq9GKfJqvGAGq3C0+MnEamnis
 iYZb2QfbwmLm7BY8v4z+SPJ4iAW2uB9K4lUlT/dNOVxLUHQtv+JMBXKxlxAq2MtoZ0w=
X-Gm-Gg: AZFdTZf7M4GbtUtsU5sm/Ek5P1d994wOGK572sJ/HVEs3OdiR3GWRT3gM9ckra8MvHL
 G2ECP5yUGIovlS7FMWjpDCUhnEBBRDzVb56yzqlRPbURh2Sv9ZVG7g/OHN3elPuvm0TTK2ld/x7
 vpQCCBqqaThNq1MhGwk0VffZUOO1HPHpw6cs4HTwQ4ltAEckYp8Hp11A7lsX2ipDlAnrZYt59PL
 4KQ3qXkXw9f6k//GDo40U7yILSE9lQNmFp2Ml9frY9caXuRzwiklcKGAuUjldNz2keONdEUNj0N
 lo7oC+VKhv+madKcx0ZX4/P7XZhpsJu2NC1TC8xiAevlZlLx0sfYaGQzmMQynYGGY9472Y6KjFz
 r0TvgSDD+ntwkbecI3e4rZTTY6padr21mhdE2usad6CEq2VBG7iOVMf5eJlBfzrXQnIZRbR1mAW
 cT7vlFgMrha1209wKabQFZMXJFUlHs1tZNlUiGJdUCwftg2xNLYvWHYdoZHfUjenzJfSYF5GC0Y
 gCo4RZ6+c5kgQB/Je5jh1yXlrZ6PMjgp2AqfqXl5lLJosIrTABuUmw602AsBile2k5lgoTTa3h/
 UoH+5VHRGMohXSq9NpEbMTO6nYZH+d7zbC9tqMIHK0lNdd7cSw==
X-Received: by 2002:a05:600d:18:b0:4bb:abe2:bbce with SMTP id
 5b1f17b1804b1-4bbabe2bcc5mr292019895e9.29.1796142081502; 
 Tue, 01 Dec 2026 08:21:21 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbb39dd4e7sm335543665e9.0.2026.12.01.08.21.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:21:17 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 474865F7EC;
 Tue, 01 Dec 2026 16:21:16 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Daniel P. =?utf-8?Q?Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org,  qemu-arm@nongnu.org,  Niek Linnenbank
 <nieklinnenbank@gmail.com>,  Peter Maydell <peter.maydell@linaro.org>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,  Brian
 Cain <brian.cain@oss.qualcomm.com>,  Strahinja Jankovic
 <strahinja.p.jankovic@gmail.com>,  Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>
Subject: Re: [PATCH for 11.2] tests/functional: update to newer sunxi
 kernels again
In-Reply-To: <20261201120644.2591936-1-berrange@redhat.com> ("Daniel P.
 =?utf-8?Q?Berrang=C3=A9=22's?= message of "Tue, 1 Dec 2026 12:06:44 +0000")
References: <20261201120644.2591936-1-berrange@redhat.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Tue, 01 Dec 2026 16:21:16 +0000
Message-ID: <87pkvl2cqr.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x32d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Daniel P. Berrang=C3=A9 <berrange@redhat.com> writes:

> The recent update to 6.6.44 kernels did not survive long, before
> armbian purged that version from their download site.

Are there stable kernels being updated a lot or have we ended up
inadvertently tracking a testing/sid kernel?

>
> Update to the newer 6.18.65 version that is the newest version
> published which has 'linux-image-current' kernels for sunxi.
>
> The newer kernels do not detect a gmac device, possibly due to
> the driver being disabled.
>
> Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>
> ---
>  tests/functional/arm/test_bpim2u.py     | 26 ++++++++++++++-----------
>  tests/functional/arm/test_cubieboard.py | 16 +++++++--------
>  tests/functional/arm/test_orangepi.py   | 20 +++++++++----------
>  tests/functional/arm/test_replay.py     | 12 ++++++------
>  4 files changed, 39 insertions(+), 35 deletions(-)
>
> diff --git a/tests/functional/arm/test_bpim2u.py b/tests/functional/arm/t=
est_bpim2u.py
> index e6fd80ae9d0..69cb3e6f31f 100755
> --- a/tests/functional/arm/test_bpim2u.py
> +++ b/tests/functional/arm/test_bpim2u.py
> @@ -10,14 +10,16 @@
>  from qemu_test import skipBigDataTest
>  from qemu_test.utils import image_pow2ceil_expand
>=20=20
> +from unittest import skip
> +
>=20=20
>  class BananaPiMachine(LinuxKernelTest):
>=20=20
>      ASSET_DEB =3D Asset(
> -        ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
> -         'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
> -         'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
> -        'd960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe7=
8')
> +        ('https://apt.armbian.com/pool/main/l/linux-6.18.65/'
> +         'linux-image-current-sunxi_26.11.4_armhf__6.18.65-'
> +         'S4700-D7c7d-P2865-C70ca-H4b9e-HKff8b-V014b-Bdf9b-CVEfee3-R448a=
.deb'),
> +        '2884801a24fa8da60b8ee07ec7650c1cc73571a4013c0bf4a986c136bd07771=
5')
>=20=20
>      ASSET_INITRD =3D Asset(
>          ('https://github.com/groeck/linux-build-test/raw/'
> @@ -38,8 +40,8 @@ class BananaPiMachine(LinuxKernelTest):
>      def test_arm_bpim2u(self):
>          self.set_machine('bpim2u')
>          kernel_path =3D self.archive_extract(
> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi')
> -        dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/'
> +            self.ASSET_DEB, member=3D'boot/vmlinuz-6.18.65-current-sunxi=
')
> +        dtb_path =3D ('usr/lib/linux-image-6.18.65-current-sunxi/'
>                      'sun8i-r40-bananapi-m2-ultra.dtb')
>          dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_p=
ath)
>=20=20
> @@ -57,8 +59,8 @@ def test_arm_bpim2u(self):
>      def test_arm_bpim2u_initrd(self):
>          self.set_machine('bpim2u')
>          kernel_path =3D self.archive_extract(
> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi')
> -        dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/'
> +            self.ASSET_DEB, member=3D'boot/vmlinuz-6.18.65-current-sunxi=
')
> +        dtb_path =3D ('usr/lib/linux-image-6.18.65-current-sunxi/'
>                      'sun8i-r40-bananapi-m2-ultra.dtb')
>          dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_p=
ath)
>          initrd_path =3D self.uncompress(self.ASSET_INITRD)
> @@ -84,14 +86,15 @@ def test_arm_bpim2u_initrd(self):
>          # Wait for VM to shut down gracefully
>          self.vm.wait()
>=20=20
> +    @skip("latest armbian sunxi kernels appear to be missing gmac driver=
")
>      def test_arm_bpim2u_gmac(self):
>          self.set_machine('bpim2u')
>          self.require_netdev('user')
>=20=20
>          deb_path =3D self.ASSET_DEB.fetch()
>          kernel_path =3D self.archive_extract(
> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi')
> -        dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/'
> +            self.ASSET_DEB, member=3D'boot/vmlinuz-6.18.65-current-sunxi=
')
> +        dtb_path =3D ('usr/lib/linux-image-6.18.65-current-sunxi/'
>                      'sun8i-r40-bananapi-m2-ultra.dtb')
>          dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_p=
ath)
>          rootfs_path =3D self.uncompress(self.ASSET_ROOTFS)
> @@ -118,7 +121,8 @@ def test_arm_bpim2u_gmac(self):
>          exec_command_and_wait_for_pattern(self, 'cat /proc/partitions',
>                                                  'mmcblk')
>          exec_command_and_wait_for_pattern(self, 'ifconfig eth0 up',
> -                                                 'eth0: Link is Up')
> +                                                 'eth0: Link is Up',
> +                                                 'No such device')
>          exec_command_and_wait_for_pattern(self, 'udhcpc eth0',
>              'udhcpc: lease of 10.0.2.15 obtained')
>          exec_command_and_wait_for_pattern(self, 'ping -c 3 10.0.2.2',
> diff --git a/tests/functional/arm/test_cubieboard.py b/tests/functional/a=
rm/test_cubieboard.py
> index eeafc26f90d..83c654ad959 100755
> --- a/tests/functional/arm/test_cubieboard.py
> +++ b/tests/functional/arm/test_cubieboard.py
> @@ -13,10 +13,10 @@
>  class CubieboardMachine(LinuxKernelTest):
>=20=20
>      ASSET_DEB =3D Asset(
> -        ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
> -         'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
> -         'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
> -        'd960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe7=
8')
> +        ('https://apt.armbian.com/pool/main/l/linux-6.18.65/'
> +         'linux-image-current-sunxi_26.11.4_armhf__6.18.65-'
> +         'S4700-D7c7d-P2865-C70ca-H4b9e-HKff8b-V014b-Bdf9b-CVEfee3-R448a=
.deb'),
> +        '2884801a24fa8da60b8ee07ec7650c1cc73571a4013c0bf4a986c136bd07771=
5')
>=20=20
>      ASSET_INITRD =3D Asset(
>          ('https://github.com/groeck/linux-build-test/raw/'
> @@ -38,8 +38,8 @@ class CubieboardMachine(LinuxKernelTest):
>      def test_arm_cubieboard_initrd(self):
>          self.set_machine('cubieboard')
>          kernel_path =3D self.archive_extract(
> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi')
> -        dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/' +
> +            self.ASSET_DEB, member=3D'boot/vmlinuz-6.18.65-current-sunxi=
')
> +        dtb_path =3D ('usr/lib/linux-image-6.18.65-current-sunxi/' +
>                      'sun4i-a10-cubieboard.dtb')
>          dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_p=
ath)
>          initrd_path =3D self.uncompress(self.ASSET_INITRD)
> @@ -69,8 +69,8 @@ def test_arm_cubieboard_initrd(self):
>      def test_arm_cubieboard_sata(self):
>          self.set_machine('cubieboard')
>          kernel_path =3D self.archive_extract(
> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi')
> -        dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/' +
> +            self.ASSET_DEB, member=3D'boot/vmlinuz-6.18.65-current-sunxi=
')
> +        dtb_path =3D ('usr/lib/linux-image-6.18.65-current-sunxi/' +
>                      'sun4i-a10-cubieboard.dtb')
>          dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_p=
ath)
>=20=20
> diff --git a/tests/functional/arm/test_orangepi.py b/tests/functional/arm=
/test_orangepi.py
> index c9cfdbd67aa..2c690a9dcf0 100755
> --- a/tests/functional/arm/test_orangepi.py
> +++ b/tests/functional/arm/test_orangepi.py
> @@ -16,10 +16,10 @@
>  class OrangePiMachine(LinuxKernelTest):
>=20=20
>      ASSET_DEB =3D Asset(
> -        ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
> -         'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
> -         'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
> -        'd960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe7=
8')
> +        ('https://apt.armbian.com/pool/main/l/linux-6.18.65/'
> +         'linux-image-current-sunxi_26.11.4_armhf__6.18.65-'
> +         'S4700-D7c7d-P2865-C70ca-H4b9e-HKff8b-V014b-Bdf9b-CVEfee3-R448a=
.deb'),
> +        '2884801a24fa8da60b8ee07ec7650c1cc73571a4013c0bf4a986c136bd07771=
5')
>=20=20
>      ASSET_INITRD =3D Asset(
>          ('https://github.com/groeck/linux-build-test/raw/'
> @@ -50,8 +50,8 @@ class OrangePiMachine(LinuxKernelTest):
>      def test_arm_orangepi(self):
>          self.set_machine('orangepi-pc')
>          kernel_path =3D self.archive_extract(
> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi')
> -        dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/' +
> +            self.ASSET_DEB, member=3D'boot/vmlinuz-6.18.65-current-sunxi=
')
> +        dtb_path =3D ('usr/lib/linux-image-6.18.65-current-sunxi/' +
>                      'sun8i-h3-orangepi-pc.dtb')
>          dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_p=
ath)
>=20=20
> @@ -69,8 +69,8 @@ def test_arm_orangepi(self):
>      def test_arm_orangepi_initrd(self):
>          self.set_machine('orangepi-pc')
>          kernel_path =3D self.archive_extract(
> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi')
> -        dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/' +
> +            self.ASSET_DEB, member=3D'boot/vmlinuz-6.18.65-current-sunxi=
')
> +        dtb_path =3D ('usr/lib/linux-image-6.18.65-current-sunxi/' +
>                      'sun8i-h3-orangepi-pc.dtb')
>          dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_p=
ath)
>          initrd_path =3D self.uncompress(self.ASSET_INITRD)
> @@ -100,8 +100,8 @@ def test_arm_orangepi_sd(self):
>          self.set_machine('orangepi-pc')
>          self.require_netdev('user')
>          kernel_path =3D self.archive_extract(
> -            self.ASSET_DEB, member=3D'boot/vmlinuz-6.6.44-current-sunxi')
> -        dtb_path =3D ('usr/lib/linux-image-6.6.44-current-sunxi/' +
> +            self.ASSET_DEB, member=3D'boot/vmlinuz-6.18.65-current-sunxi=
')
> +        dtb_path =3D ('usr/lib/linux-image-6.18.65-current-sunxi/' +
>                      'sun8i-h3-orangepi-pc.dtb')
>          dtb_path =3D self.archive_extract(self.ASSET_DEB, member=3Ddtb_p=
ath)
>          rootfs_path =3D self.uncompress(self.ASSET_ROOTFS)
> diff --git a/tests/functional/arm/test_replay.py b/tests/functional/arm/t=
est_replay.py
> index ee61f475930..b8015e2ee52 100755
> --- a/tests/functional/arm/test_replay.py
> +++ b/tests/functional/arm/test_replay.py
> @@ -24,10 +24,10 @@ def test_virt(self):
>          self.run_rr(kernel_path, kernel_command_line, console_pattern, s=
hift=3D1)
>=20=20
>      ASSET_CUBIE_KERNEL =3D Asset(
> -        ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
> -         'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
> -         'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
> -        'd960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe7=
8')
> +        ('https://apt.armbian.com/pool/main/l/linux-6.18.65/'
> +         'linux-image-current-sunxi_26.11.4_armhf__6.18.65-'
> +         'S4700-D7c7d-P2865-C70ca-H4b9e-HKff8b-V014b-Bdf9b-CVEfee3-R448a=
.deb'),
> +        '2884801a24fa8da60b8ee07ec7650c1cc73571a4013c0bf4a986c136bd07771=
5')
>=20=20
>      ASSET_CUBIE_INITRD =3D Asset(
>          ('https://github.com/groeck/linux-build-test/raw/'
> @@ -37,9 +37,9 @@ def test_virt(self):
>      def test_cubieboard(self):
>          self.set_machine('cubieboard')
>          kernel_path =3D self.archive_extract(self.ASSET_CUBIE_KERNEL,
> -            member=3D'boot/vmlinuz-6.6.44-current-sunxi')
> +            member=3D'boot/vmlinuz-6.18.65-current-sunxi')
>          dtb_path =3D self.archive_extract(self.ASSET_CUBIE_KERNEL,
> -            member=3D'usr/lib/linux-image-6.6.44-current-sunxi/sun4i-a10=
-cubieboard.dtb')
> +            member=3D'usr/lib/linux-image-6.18.65-current-sunxi/sun4i-a1=
0-cubieboard.dtb')
>          initrd_path =3D self.uncompress(self.ASSET_CUBIE_INITRD)
>=20=20
>          kernel_command_line =3D (self.KERNEL_COMMON_COMMAND_LINE +

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

