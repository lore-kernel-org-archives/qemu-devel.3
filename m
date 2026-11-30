Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45C3606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:51:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2if-0005d8-CD; Mon, 30 Nov 2026 09:51:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xY2iG-0005GH-1H; Mon, 30 Nov 2026 09:50:41 -0500
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xY2iB-0003Bc-GR; Mon, 30 Nov 2026 09:50:39 -0500
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
 by hzbj-icmmx-6 (Coremail) with UTF8SMTP id AQAAfwCHj1sljQ1rzy84Ag--.2888S2;
 Mon, 30 Nov 2026 22:50:14 +0800 (CST)
Received: from [192.168.31.147] (unknown [113.246.117.166])
 by mail (Coremail) with SMTP id AQAAf8Dw4XUejQ1rNbcBAQ--.43915S2;
 Mon, 30 Nov 2026 22:50:07 +0800 (CST)
Message-ID: <6f5b4dd5-ff9e-4dc3-a2e1-45a23179c512@phytium.com.cn>
Date: Mon, 30 Nov 2026 22:48:50 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 19/20] tests/functional: add ROCK 5B boot tests
To: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>, qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-block@nongnu.org, kvm@vger.kernel.org,
 Peter Maydell <peter.maydell@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Alistair Francis <alistair@alistair23.me>, Kevin Wolf <kwolf@redhat.com>,
 Hanna Reitz <hreitz@redhat.com>, Kuan-Wei Chiu <visitorckw@gmail.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Chao Liu <chao.liu@processmission.com>, "Michael S. Tsirkin"
 <mst@redhat.com>, bin.meng@processmission.com
References: <cover.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
 <8cd4501fe456862b5d1a00fa8f41aeff67412811.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
From: Tao Tang <tangtao1634@phytium.com.cn>
In-Reply-To: <8cd4501fe456862b5d1a00fa8f41aeff67412811.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8Dw4XUejQ1rNbcBAQ--.43915S2
X-CM-SenderInfo: pwdqw3tdrrljuu6sx5pwlxzhxfrphubq/1tbiAQAPBWsMfUgcLAARs4
Authentication-Results: hzbj-icmmx-6; spf=neutral smtp.mail=tangtao163
 4@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoW3Wr4rXFy3Kr45WF13ArW7CFg_yoWfCw1rp3
 yUAr15KrZ7WF17Xr18KF48uF4ftws5ZFW7Jr47Xr4F93W3JF1IgF4Ygr10k3y3Xryv93s5
 AFZaqr4fKr45CaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
 DUYxn0WfASr-VFAU7a7-sFnT9fnUUIcSsGvfJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJUUU
 UUUUU
Received-SPF: pass client-ip=162.243.164.118;
 envelope-from=tangtao1634@phytium.com.cn;
 helo=zg8tmtyylji0my4xnjqumte4.icoremail.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 2026/11/29 03:42, Yifan Wang wrote:
> From: Chao Liu <chao.liu@processmission.com>
>
> Add tests for both boot methods, direct Linux booting and firmware
> booting, and check that the boot flow works for each of them.
>
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
> ---
>   MAINTAINERS                              |   1 +
>   tests/functional/aarch64/meson.build     |   2 +
>   tests/functional/aarch64/test_rock_5b.py | 118 +++++++++++++++++++++++
>   3 files changed, 121 insertions(+)
>   create mode 100755 tests/functional/aarch64/test_rock_5b.py
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e5360538ec..c0b8723c1d 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1074,6 +1074,7 @@ F: hw/timer/rockchip-hptimer.c
>   F: include/hw/arm/rk3588.h
>   F: include/hw/misc/rk3588-scmci.h
>   F: include/hw/timer/rockchip-hptimer.h
> +F: tests/functional/aarch64/test_rock_5b.py
>   
>   SABRELITE / i.MX6
>   M: Peter Maydell <peter.maydell@linaro.org>
> diff --git a/tests/functional/aarch64/meson.build b/tests/functional/aarch64/meson.build
> index f0881bed16..d6b79314e6 100644
> --- a/tests/functional/aarch64/meson.build
> +++ b/tests/functional/aarch64/meson.build
> @@ -11,6 +11,7 @@ test_aarch64_timeouts = {
>     'reverse_debug' : 180,
>     'rme_virt' : 1200,
>     'rme_sbsaref' : 1200,
> +  'rock_5b' : 180,
>     'sbsaref_alpine' : 1200,
>     'sbsaref_freebsd' : 720,
>     'smmu' : 720,
> @@ -45,6 +46,7 @@ tests_aarch64_system_thorough = [
>     'reverse_debug',
>     'rme_virt',
>     'rme_sbsaref',
> +  'rock_5b',
>     'sbsaref',
>     'sbsaref_alpine',
>     'sbsaref_freebsd',
> diff --git a/tests/functional/aarch64/test_rock_5b.py b/tests/functional/aarch64/test_rock_5b.py
> new file mode 100755
> index 0000000000..5789cfb2c2
> --- /dev/null
> +++ b/tests/functional/aarch64/test_rock_5b.py
> @@ -0,0 +1,118 @@
> +# Functional test for ROCK 5B SPL, U-Boot and direct Linux boot
> +#
> +# Copyright (C) 2026 Process Mission
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +
> +from qemu_test import Asset, QemuSystemTest, skipIfMissingCommands
> +from qemu_test import exec_command, exec_command_and_wait_for_pattern
> +from qemu_test import wait_for_console_pattern
> +
> +
> +class Rock5BMachine(QemuSystemTest):
> +
> +    ASSET_IMAGE = Asset(
> +        ('https://github.com/processmission/qemu-machine-images/releases/'
> +         'download/v1.2.0/aarch64-rock-5b-v1.2.0.tar.zst'),
> +        'bbec789f25a5e87adb1aeabf58294551d2a26bbf076e0041935f307a9492ce6f')
> +
> +    UBOOT_PATTERNS = ('U-Boot SPL 2025.01',
> +                      'Trying to boot from SPI',
> +                      'U-Boot 2025.01',
> +                      'SF: Detected xt25f128',
> +                      'SF: 12582912 bytes @ 0x400000 Read: OK',
> +                      'Starting kernel')
> +    LINUX_PATTERNS = ('Booting Linux on physical CPU',)
> +    LINUX_APPEND = ('console=ttyS2,1500000n8 '
> +                    'earlycon=uart8250,mmio32,0xfeb50000 '
> +                    'rdinit=/init')
> +
> +    def _extract_images(self) -> None:
> +        self.require_accelerator('tcg')
> +        self.set_machine('rock-5b')
> +        archive = self.uncompress(self.ASSET_IMAGE, target='images.tar',
> +                                  format='zstd')
> +        self.archive_extract(archive, format='tar')
> +
> +    def _boot_and_login(self, patterns: tuple[str, ...]) -> None:
> +        for pattern in patterns + ('rock5b login:',):
> +            wait_for_console_pattern(self, pattern, 'Kernel panic')
> +        exec_command_and_wait_for_pattern(self, 'root', '# ')
> +
> +    def _check_guest(self, command: str) -> None:
> +        # Split the marker so an echoed command cannot satisfy the check.
> +        exec_command_and_wait_for_pattern(
> +            self,
> +            command + " && printf '\\nROCK5B_%s\\n' OK"
> +                      " || printf '\\nROCK5B_%s\\n' FAIL",
> +            'ROCK5B_OK', 'ROCK5B_FAIL')
> +        wait_for_console_pattern(self, '# ')
> +
> +    def _check_board(self) -> None:
> +        self._check_guest('test "$(uname -m)" = aarch64')
> +        self._check_guest('test "$(grep -c ^processor /proc/cpuinfo)" -eq 8')
> +        self._check_guest('test -c /dev/ttyS2 && '
> +                          'test -d /sys/devices/system/cpu/cpu7')
> +        self._check_guest(
> +            'test "$(tr -d \'\\000\' < /proc/device-tree/model)" '
> +            '= \'Radxa ROCK 5B\'')
> +        self._check_guest(
> +            "tr '\\000' '\\n' < /proc/device-tree/compatible | "
> +            "grep -qx 'radxa,rock-5b'")
> +        self._check_guest(
> +            "printf 'rock5b-boot\\n' > /root/boot-check && "
> +            'test "$(cat /root/boot-check)" = rock5b-boot')
> +
> +    def _reboot_and_poweroff(self, patterns: tuple[str, ...]) -> None:
> +        exec_command(self, 'reboot -f')
> +        self._boot_and_login(patterns)
> +        self._check_guest('test "$(grep -c ^processor /proc/cpuinfo)" -eq 8')
> +        self._check_guest('test ! -e /root/boot-check')
> +
> +        exec_command_and_wait_for_pattern(self, 'poweroff -f',
> +                                          'reboot: Power down')
> +        self.vm.wait()
> +        self.assertEqual(self.vm.exitcode(), 0)
> +
> +    @skipIfMissingCommands('zstd')
> +    def test_flash_boot(self) -> None:
> +        self._extract_images()
> +        firmware = self.scratch_file('images', 'u-boot-spl.bin')
> +        flash = self.scratch_file('images', 'spi-nor.img')
> +
> +        self.vm.set_console()
> +        self.vm.add_args('-accel', 'tcg', '-m', '2G', '-smp', '8',
> +                         '-bios', firmware,
> +                         '-drive', f'if=mtd,index=0,file={flash},'
> +                                   'format=raw,snapshot=on')
> +        self.vm.launch()
> +        self._boot_and_login(self.UBOOT_PATTERNS)
> +        self._check_board()
> +        self._reboot_and_poweroff(self.UBOOT_PATTERNS)
> +
> +    @skipIfMissingCommands('zstd')
> +    def test_direct_boot(self) -> None:
> +        self._extract_images()
> +
> +        self.vm.set_console()
> +        # 5 GiB of RAM continues above the peripheral hole at 0x100000000.
> +        self.vm.add_args('-accel', 'tcg', '-m', '5G', '-smp', '8',
> +                         '-kernel', self.scratch_file('images', 'Image'),
> +                         '-initrd',
> +                         self.scratch_file('images', 'rootfs.cpio.gz'),
> +                         '-dtb',
> +                         self.scratch_file('images', 'rk3588-rock-5b.dtb'),
> +                         '-append', self.LINUX_APPEND)
> +        self.vm.launch()
> +        self._boot_and_login(self.LINUX_PATTERNS)
> +        self._check_board()
> +        self._check_guest('grep -q rdinit=/init /proc/cmdline')
> +        self._check_guest('test -d /proc/device-tree/memory@100000000')
> +        # Low RAM ends at 0xf0000000, which is 3932160 KiB.
> +        self._check_guest(
> +            'test "$(awk \'/^MemTotal/ {print $2}\' /proc/meminfo)" '
> +            '-gt 3932160')
> +        self._reboot_and_poweroff(self.LINUX_PATTERNS)
> +
> +
> +if __name__ == '__main__':
> +    QemuSystemTest.main()

Hi Yifan,

I tested the SPI boot path with the images from patch 19. With both -m 
2G and -m 5G, U-Boot reported only 512 MiB of DRAM. I used the following 
command for the first run and changed only -m 2G to -m 5G for the second:
./qemu-system-aarch64 \
     -serial mon:stdio -display none -vga none \
     -machine rock-5b -accel tcg -m 2G -smp 8 \
     -bios images/u-boot-spl.bin \
     -drive if=mtd,index=0,file=images/spi-nor.img,format=raw,snapshot=on

Both runs reached Linux. The relevant U-Boot output was identical:

```

U-Boot SPL 2025.01 (Jun 08 2026 - 20:20:00 +0000)
Trying to boot from SPI
## Checking hash(es) for config config-1 ... OK
## Checking hash(es) for Image u-boot ... sha256+ OK
## Checking hash(es) for Image fdt-1 ... sha256+ OK


U-Boot 2025.01 (Jun 08 2026 - 20:20:00 +0000)

Model: Radxa ROCK 5B
DRAM:  512 MiB (effective 510 MiB)
fusb302 usb-typec@22: cannot write 0x01 to 0x0c, ret=-121

.....

```


I checked uboot probe callback for rk3588 in [1] as showed below:

static int rk3588_dmc_probe(struct udevice *dev)
{
     struct dram_info *priv = dev_get_priv(dev);

     priv->pmugrf = syscon_get_first_range(ROCKCHIP_SYSCON_PMUGRF);
     priv->info.base = CFG_SYS_SDRAM_BASE;
     priv->info.size =
rockchip_sdram_size((phys_addr_t)&priv->pmugrf->os_reg[2]) +
rockchip_sdram_size((phys_addr_t)&priv->pmugrf->os_reg[4]);

     return 0;
}


It uses default pmugrf that is defined in device tree [2] to specify the 
RAM info. The offset of pmugrf is 0xfd58a000, which is also defined in 
qemu/hw/arm/rk3588.c#L87, as a part of unimplemented device. All the 
Read from it will return zero.

Unfortunately, uboot decodes it as two 256MB [3]. That accounts for the 
512 MiB in both runs.


Could the board initialize these registers based on -m so that uboot 
reports the configured DRAM size? I found a similar example in upstream 
QEMU: it will report the configured RAM size in GiB through the 
PLAT_DDR_CFG register [4]. uboot reads that field in dram_init() to set 
gd->ram_size [5].


Thanks,

Tao


[1] 
https://github.com/u-boot/u-boot/blob/v2025.01/drivers/ram/rockchip/sdram_rk3588.c#L23-L27

[2] 
https://github.com/u-boot/u-boot/blob/v2025.01/arch/arm/mach-rockchip/rk3588/syscon_rk3588.c#L12

[3] 
https://github.com/u-boot/u-boot/blob/v2025.01/arch/arm/mach-rockchip/sdram.c#L344-L360

[4] 
https://github.com/qemu/qemu/blob/9cda597a1a3903d090e8e55e23f5b8a859da88ab/hw/mips/boston.c#L256-L260

[5] 
https://github.com/u-boot/u-boot/blob/v2025.01/board/imgtec/boston/ddr.c#L16-L23




