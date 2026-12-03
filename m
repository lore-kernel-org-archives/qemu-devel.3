Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1880D606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Xg4NuUa4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7RM-0001Dw-Um; Thu, 03 Dec 2026 09:05:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7Ps-0007J3-AY; Thu, 03 Dec 2026 09:04:11 -0500
Received: from smtp47.tsinghua.edu.cn ([101.6.4.71] helo=tsinghua.edu.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7Pp-0000ue-Pn; Thu, 03 Dec 2026 09:04:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
 Date:Message-ID:In-Reply-To:References:MIME-Version:
 Content-Transfer-Encoding; bh=BJoCU/hKyohzNA0HW6TGfSDIaR68i6wqCV
 9qOCaxUF0=; b=Xg4NuUa4DleQAaqOZjWWCdhmOK+fLFOiBaWeSITH10tMN2Ai9d
 Q6UyPCn3Lc2IVQPgS8RYFid/goNn6FifxXOCntelpPeHu14xvaykqWK1V57Gq8YC
 PViVDJFOoBHoAtGQAROmo2D6YQAHcCSj/xjuDLhbmyK0L5AkP+hQ6IXk0=
Received: from ubuntu (unknown [101.5.155.157])
 by web3 (Coremail) with SMTP id ygQGZQA3242SdhFrYrvpAA--.57140S24;
 Thu, 03 Dec 2026 22:03:59 +0800 (CST)
From: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
To: qemu-devel@nongnu.org
Cc: bin.meng@processmission.com, tangtao1634@phytium.com.cn,
 Chao Liu <chao.liu@processmission.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v3 22/22] docs/system/arm: document the Radxa ROCK 5B machine
Date: Thu,  3 Dec 2026 22:02:56 +0800
Message-ID: <b77c83a03130fc81c29959d7be328ed26be395eb.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
References: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: ygQGZQA3242SdhFrYrvpAA--.57140S24
X-Coremail-Antispam: 1UD129KBjvJXoWxAFWDur48WrWUGryxKFyfWFg_yoWrur1kp3
 ZIk34SkrZ7GFWfWrs3GF4xXr43J3Wvv3yUAr1xJ3s5ZFsxAry8tw1DKF1Fka47WFWSkF4Y
 vryIqFyUuan5Ww7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUmGb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
 8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
 jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI
 8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E
 87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20x
 vEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj
 6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7
 CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6ry5MxAIw28IcxkI7VAKI48JMxC20s026xCa
 FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
 Wlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26ryj
 6F1UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8Jr0_Cr1UMIIF0xvE42xK8VAvwI8IcIk0rV
 WUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWx
 JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8cVy7UUUUU==
X-CM-SenderInfo: fzn1wj2s6ptxtovo32xlqjx3vdohv3gofq/
Received-SPF: pass client-ip=101.6.4.71;
 envelope-from=w-yf22@mails.tsinghua.edu.cn; helo=tsinghua.edu.cn
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Liu <chao.liu@processmission.com>

Document the currently implemented RK3588 SoC and ROCK 5B board,
covering the modeled hardware and the boot commands.

Signed-off-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
---
 MAINTAINERS                 |  1 +
 docs/system/arm/rock-5b.rst | 90 +++++++++++++++++++++++++++++++++++++
 docs/system/target-arm.rst  |  1 +
 3 files changed, 92 insertions(+)
 create mode 100644 docs/system/arm/rock-5b.rst

diff --git a/MAINTAINERS b/MAINTAINERS
index e6f6b488b0..4d2ab06635 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1076,6 +1076,7 @@ F: include/hw/misc/rk3588-grf.h
 F: include/hw/misc/rk3588-pmu.h
 F: include/hw/misc/rk3588-scmci.h
 F: include/hw/timer/rockchip-hptimer.h
+F: docs/system/arm/rock-5b.rst
 F: tests/functional/aarch64/test_rock_5b.py
 
 SABRELITE / i.MX6
diff --git a/docs/system/arm/rock-5b.rst b/docs/system/arm/rock-5b.rst
new file mode 100644
index 0000000000..6e05cef029
--- /dev/null
+++ b/docs/system/arm/rock-5b.rst
@@ -0,0 +1,90 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+
+Radxa ROCK 5B (``rock-5b``)
+===========================
+
+The ``rock-5b`` machine models the Radxa ROCK 5B single-board computer,
+which is built around the Rockchip RK3588 SoC.
+
+Supported devices
+-----------------
+
+The ``rock-5b`` machine supports the following devices:
+
+* 4 Cortex-A55 and 4 Cortex-A76 CPUs
+* GICv3 and the architectural timers
+* System and PMU SRAM
+* CPU power control and PMU SRAM boot remapping
+* HPTIMER boot control register (enable bit)
+* UART1 through UART9
+* Rockchip SFC with a 16 MiB SPI NOR flash
+* Clock and reset unit (CRU) registers
+* PMU0_GRF, PMU1_GRF and SYS_GRF registers
+* SCMI Base and Clock protocols over SMC (CPU and DSU clocks)
+* OTP controller
+
+The machine always uses all eight CPUs and supports 128 MiB to 16 GiB
+of RAM, with 2 GiB as the default.
+
+Boot options
+------------
+
+The ``rock-5b`` machine boots U-Boot SPL when ``-bios`` is given and
+Linux directly when ``-kernel`` is given. Exactly one of these options
+must be supplied.
+
+U-Boot SPL is supplied as a raw binary with ``-bios``. QEMU loads it
+at ``0x00000000`` and starts it at EL3. The SPI NOR firmware FIT must
+boot U-Boot through TF-A BL31. U-Boot supplies the device tree from the
+Linux FIT image; ``-dtb`` cannot be used with this method.
+
+Direct Linux boot supplies an AArch64 Linux ``Image`` with ``-kernel``
+and a device tree with ``-dtb``; ``-initrd`` and ``-append`` are optional.
+Linux starts at Non-secure EL2, with QEMU providing PSCI and SCMI services.
+QEMU does not generate a device tree.
+
+Running
+-------
+
+The first ``-serial`` option connects to UART2, the debug console on
+the board's header; further ``-serial`` options connect to UART1 and
+UART3 through UART9 in that order.
+
+U-Boot SPL boot
+~~~~~~~~~~~~~~~
+
+With ``u-boot-spl.bin`` and ``spi-nor.img``:
+
+.. code-block:: bash
+
+   $ qemu-system-aarch64 \
+       -machine rock-5b -m 2G -smp 8 \
+       -display none -monitor none -serial stdio \
+       -bios u-boot-spl.bin \
+       -drive if=mtd,index=0,file=spi-nor.img,format=raw
+
+The SPI NOR image must be exactly 16 MiB. Add ``snapshot=on`` to the
+drive option to discard guest writes.
+
+Direct Linux boot
+~~~~~~~~~~~~~~~~~
+
+With ``Image``, ``rootfs.cpio.gz`` and ``rk3588-rock-5b.dtb``:
+
+.. code-block:: bash
+
+   $ qemu-system-aarch64 \
+       -machine rock-5b -m 2G -smp 8 \
+       -display none -monitor none -serial stdio \
+       -kernel Image -initrd rootfs.cpio.gz -dtb rk3588-rock-5b.dtb \
+       -append "console=ttyS2,1500000n8 rdinit=/init"
+
+Limitations
+-----------
+
+The machine is TCG-only; KVM is not supported. Only the devices listed
+above are modeled, and the remaining RK3588 peripherals are unimplemented.
+DRAM is assumed to be initialized; BootROM and DDR training are not
+emulated. Migration, VM snapshots and system suspend are unsupported.
+Power-off through BL31 does not terminate QEMU because the PMIC is not
+modeled.
diff --git a/docs/system/target-arm.rst b/docs/system/target-arm.rst
index 260cd7e4d6..f195f74ce2 100644
--- a/docs/system/target-arm.rst
+++ b/docs/system/target-arm.rst
@@ -95,6 +95,7 @@ Board-specific documentation
    arm/mcimx7d-sabre
    arm/imx8m
    arm/orangepi
+   arm/rock-5b
    arm/raspi
    arm/collie
    arm/sx1
-- 
2.53.0


