Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA72A606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 20:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Le/Wmadx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZDFA-0005lc-1R; Thu, 03 Dec 2026 15:17:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xZDF5-0005jj-8g
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 15:17:23 -0500
Received: from mail-vk1-xa2f.google.com ([2607:f8b0:4864:20::a2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xZDF1-0006hg-I8
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 15:17:23 -0500
Received: by mail-vk1-xa2f.google.com with SMTP id
 71dfb90a1353d-5eaaa9b1591so82409e0c.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 12:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796329035; x=1796933835; darn=nongnu.org;
 h=in-reply-to:references:from:to:cc:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZNE7QQKdWKOawafVSyiR+KEouHLo747qNd8uKqHFBfE=;
 b=Le/WmadxISQNtctvk90Lx25kGSa467DaEvvt5qxLdPROEsVGXQQHpqh2IZvx4pHFe+
 Jm4NyfYYqJG8jNQ3oJkz5J72rUAfqoZeOmZ9yTAKN/zT04Hn3hXwgxdHzE/W9ze5mmq5
 Ebl8gr8C3HjSScSNjSeIwRAcq6GumA94jmu7k6Sw1wJtqciJCagc4O7btB+YLXSfjJvS
 9DYdpNPXQDg/5AL76+/EzREyQt1tYmZ3+bxp67rjGlcOXbntk8B9E28ofaEzMz3TLaSR
 NS5x3vy1tN5QTAMzQprz3aCJPYPWarh+EBW1uLkstbZdRNuKTGTR2qdpSYmGl7HjES0D
 xapQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796329035; x=1796933835;
 h=in-reply-to:references:from:to:cc:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZNE7QQKdWKOawafVSyiR+KEouHLo747qNd8uKqHFBfE=;
 b=xh/KsDGRgJN/NqxuipveiVvJyVaeQHKNr2Bw+1DF4YicijXuQtmKHfRsf+yQWlYGe6
 Wb55+WWqcsIYvshtAJDAcmwQnpj7Cs9hAe1Mt5rLdrqSAegmzF5yDLoMS2TFROb01QIX
 7RUzSn7L+3YO74edq2n7qCPZ/jlpBBGnLv9Ga396Slkn45Dy1JazsjWfwwhBuvcOsSNW
 3z4K8SFd/OoJ/xHWgz9NRMsbqgYlNp2oyFvBYrAuQ8LpsvkyFKqL+PtjD+ShFIJ0IqhB
 W4DyIWrwmyNbXOA8wXhyYLc7wDQioewlhPK8fej+k8ZCzGfXQcNWVQdM1yUQR+pjlh8/
 IvSQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF9w/fQKYIAysSuDgQldGt6/djfmryxZbH2l8v0X3HlyjFr3LK80n9DSi+QGrqUSUCItscYwCnXRsG5@nongnu.org
X-Gm-Message-State: APuU4Z/fMWZ7BL6VuA0EpXRfsIGIqcO9ts5o4o+MwGIP6cQo+FLOSU69
 s6gY6glZuY77oDBiDBDUh4BxJ2ymMTpJaBSXcik6IHh2f82VMh3qltwsPxsZER6qQb8=
X-Gm-Gg: AZFdTZefT/1wcoJwWC0Hal6xWM+O1yb5caUrp+IAHb9btfd5h5qEATjyxoKjPD8KSlr
 udYYqFxy3PGhxNcaWAHP3Mi+nKFv3M79EHHS6ExQ6dlrMK/PQRaGIXUp576Z+U/V8rkS86S8UFi
 gZ1f3AYlM1HIhKrTmd4AeILFwVkdeIsbS2TgroekZuEiKdvkognu9qV9BEySwIlD9O5gIMwF0jy
 p42zkFz0V2ZrmTVLBgyrs2n/AkAynS6NQIZIBac+G2T4Fv60+NZeHVAUMKZeJ/wKw6IZbtjhjvV
 Erwm9Rmiru1c9zLBsS2Hvt9dSVGgitFJG+ky5oqp2n7Wdx9ZJhBQtZqncQ1qmPx9wbF1CybRTtf
 f/WIdjy7ZwnnM/KNdSaeCgfHGpy1PZ1kB+uLSduOrUvJvRffdb/zaPcgsfY+vX+7ht62o2stVV8
 Rr1eck5xjATjIbAkXAQydTbOjUFEj70tqBxJnma18sLp9/YKjtQQDml/M9m4yvYG3gZcyJrAdpA
 8xGNp0VhCaFjHR+/bf7v62g9LKC8ij/Y8AOg0N2QPQHLlTjqRZXXTRv3oIb1zRu6iU35Y8v9MDI
 BWQgdo7W19e1Yckjyq0mz4HFQT3beKAKl8ns1anN9UJhYpq4wt3t/tCdT0MU0uz8
X-Received: by 2002:a05:6122:488e:b0:5ee:415e:3f41 with SMTP id
 71dfb90a1353d-5ee8af0e00bmr32827078e0c.7.1796329035432; 
 Thu, 03 Dec 2026 12:17:15 -0800 (PST)
Received: from localhost ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 71dfb90a1353d-5ee8b609bc7sm44537661e0c.12.2026.12.03.12.17.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 12:17:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 15:17:10 -0500
Message-Id: <DNBDHWAJ8V6F.31O8I1N5I07TU@baylibre.com>
Subject: Re: [PATCH v2 0/9] Add Spacemit K3 Machine
Cc: "Palmer Dabbelt" <palmer@dabbelt.com>, "Alistair Francis"
 <alistair.francis@wdc.com>, "Weiwei Li" <liwei1518@gmail.com>, "Daniel
 Henrique Barboza" <daniel.barboza@oss.qualcomm.com>, "Liu Zhiwei"
 <zhiwei_liu@linux.alibaba.com>, "Chao Liu" <chao.liu@processmission.com>,
 <qemu-riscv@nongnu.org>, "Jeuk Kim" <jeuk20.kim@samsung.com>, "Alistair
 Francis" <alistair@alistair23.me>, "Paolo Bonzini" <pbonzini@redhat.com>,
 "Pierrick Bouvier" <pierrick.bouvier@oss.qualcomm.com>, <mps@arvanta.net>,
 <tgamblin@baylibre.com>, <w1355457260@gmail.com>,
 <qemu-riscv-bounces+qemu-riscv=archiver.kernel.org@nongnu.org>
To: "Anirudh Srinivasan" <asrinivasan@oss.tenstorrent.com>,
 <qemu-devel@nongnu.org>
From: "Trevor Gamblin" <tgamblin@baylibre.com>
X-Mailer: aerc 0.22.0
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
In-Reply-To: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2f;
 envelope-from=tgamblin@baylibre.com; helo=mail-vk1-xa2f.google.com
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

On Sun Nov 29, 2026 at 12:09 PM EST, Anirudh Srinivasan wrote:
> This series adds a spacemit-k3 machine to QEMU. The main intended usage
> of this machine is for firmware develeopment. This series models 8 X100
> harts, has SMP support, uart output, minimal implementation of syscons/
> clock controllers needed to boot, 4 types of boot media (SPI NOR, SD
> EMMC, UFS) and boot mode selection.
>
> The machine allows the user to boot with the bootrom dumped from real
> spacemit k3 hardware. If the user doesn't supply this, QEMU emulates the
> bootrom and loads the next stage from boot media in the same manner in
> which the bootrom would.=20
>
> SMP support was somewhat complicated to implement because the K3 doesn't
> have one clear way to do so. A single hart is released at reset, and the
> remaining can be woken up by M-mode IPIs or writes to a wakeup register.
> One of the syscons applies an overlay over the M-IMSIC to intercept IPIs
> while in reset and wake up the non-boot harts.
>
> If there are better ways to implement the bootrom emultion/boot media
> loading and the SMP support patch, please let me know.
>
> The model does not implement the 8 A100 harts, I2C, PCIe, networking.
>
> UFS doesn't work properly in linux yet, and requires some fixes to
> QEMU's UFS implementation, which will be sent separately.
>
> This series[1] is needed for the SPI controller to work in EDK2
> properly.
>
> A sample boot log is here[2].
>
> [1] https://lore.kernel.org/qemu-devel/20261123-m25p80_write_enable_fix-v=
2-0-0ac94f99e91f@oss.tenstorrent.com/
> [2] https://gist.github.com/asrinivasanTT/77e692e00d305051533c828fbb2d1ec=
c
>
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

Hi,

I've tested this in two ways:

1. Pulling the series (along with the separate UFS one) via b4, building it=
 on
top of QEMU master, and booting a Yocto-built rootfs using k3-pico-itx-main=
line
BSP;
2. By putting it on my development branch[1] (including rebasing onto v11.1=
.3),
building and booting using the runqemu helper.

The vendor U-Boot (2022.10) reports several ufs errors during boot, but I d=
on't
think these messages are critical to the test.

I ran qemu-system-riscv64 with:

|tgamblin@megalith ~/workspace/git/qemu (master)$ ./build/qemu-system-riscv=
64 \
|    -nic none \
|    -drive if=3Dscsi,format=3Draw,file=3D/home/tgamblin/workspace/ypbuilds=
/riscv-maint/build/tmp/deploy/images/k3-pico-itx-mainline/core-image-minima=
l-k3-pico-itx-mainline.rootfs-20261203165342.wic \
|    -drive if=3Dmtd,format=3Draw,file=3D/home/tgamblin/workspace/ypbuilds/=
riscv-maint/build/tmp/deploy/images/k3-pico-itx-mainline/core-image-minimal=
-k3-pico-itx-mainline.rootfs.nor.bin \
|    -machine spacemit-k3 \
|    -smp 8 \
|    -m 16384 \
|    -serial mon:stdio \
|    -serial null \
|    -nographic

login prompt and truncated /proc/cpuinfo content:

OpenEmbedded nodistro.0 k3-pico-itx-mainline ttyS0

Type 'root' to login with superuser privileges (no password will be asked).

|k3-pico-itx-mainline login: root
|root@k3-pico-itx-mainline:~# cat /proc/cpuinfo | head -n 9
|processor       : 0
|hart            : 0
|isa             : rv64imafdcvh_zicbom_zicbop_zicboz_ziccamoa_ziccif_ziccls=
m_ziccrse_zicntr_zicond_zicsr_zifencei_zihintntl_zihintpause_zihpm_zimop_za=
64rs_zaamo_zalrsc_zawrs_zfa_zfbfmin_zfh_zfhmin_zca_zcb_zcd_zcmop_zba_zbb_zb=
c_zbs_zkt_zvbb_zvbc_zve32f_zve32x_zve64d_zve64f_zve64x_zvfbfmin_zvfbfwma_zv=
fh_zvfhmin_zvkb_zvkg_zvkned_zvknha_zvknhb_zvksed_zvksh_zvkt_smaia_smstateen=
_ssaia_sscofpmf_ssnpm_sstc_svade_svinval_svnapot_svpbmt
|mmu             : sv39
|uarch           : spacemit,x100
|mvendorid       : 0x710
|marchid         : 0x8000000058000002
|mimpid          : 0x33d8a600
|hart isa        : rv64imafdcvh_zicbom_zicbop_zicboz_ziccamoa_ziccif_ziccls=
m_ziccrse_zicntr_zicond_zicsr_zifencei_zihintntl_zihintpause_zihpm_zimop_za=
64rs_zaamo_zalrsc_zawrs_zfa_zfbfmin_zfh_zfhmin_zca_zcb_zcd_zcmop_zba_zbb_zb=
c_zbs_zkt_zvbb_zvbc_zve32f_zve32x_zve64d_zve64f_zve64x_zvfbfmin_zvfbfwma_zv=
fh_zvfhmin_zvkb_zvkg_zvkned_zvknha_zvknhb_zvksed_zvksh_zvkt_smaia_smstateen=
_ssaia_sscofpmf_ssnpm_sstc_svade_svinval_svnapot_svpbmt
|root@k3-pico-itx-mainline:~#

For the series:

Tested-by: Trevor Gamblin <tgamblin@baylibre.com>

Thanks!
Trevor
> ---
> Changes in v2:
> - Fixed a bug where BOOT_DEV_FLAG_REG wasn't set properly, resulting in b=
oot not working when bootrom wasn't supplied
> - Improved SPI controller to support interrupts for transfer completion
> - Add docs on how to boot linux and a linux boot test
> - Limit memory selection to 16G as boot fw defaults to that without an EE=
PROM to read DDR info from
> - Added sdtrig ext to cpu definition
> - Link to v1: https://lore.kernel.org/qemu-devel/20261126023501.460848-1-=
w1355457260@gmail.com
>
> To: qemu-devel@nongnu.org
> Cc: Palmer Dabbelt <palmer@dabbelt.com>
> Cc: Alistair Francis <alistair.francis@wdc.com>
> Cc: Weiwei Li <liwei1518@gmail.com>
> Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
> Cc: Liu Zhiwei <zhiwei_liu@linux.alibaba.com>
> Cc: Chao Liu <chao.liu@processmission.com>
> Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> Cc: qemu-riscv@nongnu.org
> Cc: Jeuk Kim <jeuk20.kim@samsung.com>
> Cc: Alistair Francis <alistair@alistair23.me>
> Cc: Paolo Bonzini <pbonzini@redhat.com>
> Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> Cc: mps@arvanta.net
> Cc: tgamblin@baylibre.com
> Cc: w1355457260@gmail.com
>
> ---
> Anirudh Srinivasan (9):
>       target/riscv: Add Spacemit X100 CPU type
>       hw/ufs: Add Spacemit K3 UFS controller
>       hw/ssi: Add Spacemit K3 SPI controller
>       hw/misc: Add a model for Spacemit K3 syscons
>       riscv: Add Spacemit K3 machine
>       hw/riscv/spacemit-k3: Load next stage from boot media if bootrom is=
 not supplied
>       hw/riscv/spacemit-k3: SMP support for Spacemit K3 machine
>       docs: Document spacemit-k3 machine
>       tests/functional/riscv64: Add spacemit-k3 tests
>
>  MAINTAINERS                                  |  15 +
>  docs/system/riscv/spacemit_k3.rst            | 283 ++++++++++
>  docs/system/target-riscv.rst                 |   1 +
>  hw/misc/meson.build                          |   1 +
>  hw/misc/spacemit_k3_syscon.c                 | 530 +++++++++++++++++++
>  hw/misc/trace-events                         |  10 +
>  hw/riscv/Kconfig                             |  16 +
>  hw/riscv/meson.build                         |   1 +
>  hw/riscv/spacemit_k3.c                       | 763 +++++++++++++++++++++=
++++++
>  hw/ssi/meson.build                           |   1 +
>  hw/ssi/spacemit_k3_spi.c                     | 309 +++++++++++
>  hw/ssi/trace-events                          |   5 +
>  hw/ufs/meson.build                           |   1 +
>  hw/ufs/spacemit_k3_ufs.c                     | 109 ++++
>  hw/ufs/spacemit_k3_ufs.h                     |  27 +
>  hw/ufs/trace-events                          |   4 +
>  include/hw/misc/spacemit_k3_syscon.h         | 104 ++++
>  include/hw/riscv/spacemit_k3.h               | 104 ++++
>  include/hw/ssi/spacemit_k3_spi.h             |  55 ++
>  target/riscv/cpu-qom.h                       |   1 +
>  target/riscv/cpu.c                           |  88 +++
>  target/riscv/cpu_vendorid.h                  |   4 +
>  target/riscv/tcg/csr.h                       |   3 +
>  target/riscv/tcg/meson.build                 |   1 +
>  target/riscv/tcg/spacemit_csr.c              |  82 +++
>  tests/functional/riscv64/meson.build         |   1 +
>  tests/functional/riscv64/test_spacemit_k3.py | 137 +++++
>  27 files changed, 2656 insertions(+)
> ---
> base-commit: 8f66cb79044c370e3813c56ceb7a75a5ca2d0a0e
> change-id: 20261122-spacemit_k3-6f93beeb114a
>
> Best regards,
> -- =20
> Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>



