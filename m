Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9961606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VkFGu0OI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbFZ7-0005w1-L5; Wed, 09 Dec 2026 06:10:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xbFYu-0005uq-Ag
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 06:10:16 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xbFYp-0004EO-GX
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 06:10:16 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb9d8e8e90so7603405e9.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 03:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796814608; x=1797419408; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Eb7LQsxdiug0loYOSUx14F761U9cFV62R3XMZAoielE=;
 b=VkFGu0OI2r5HEovjvqpraiVJ7TOvDDI3rw5088rWl7VZrMqaM42WWrNRC0LpKSngWn
 Jlo3wkDu389kV8PaTbZzd9aMRenuTzXwF5uXgEdz9DYpY4XWQ/87L2CySU4J7cfWZvg9
 rfBllrnnhECYnMU5+X+HV8+VQrZvrr0al630oe80LgtbT7MSEXA2hEMuBgVUYLpBq0qU
 +/wzNvV0rq6WA4tCRN1agdBcrKvH9YN9jqls9Kpv/iAxmCxqHR863N4K9qwM0UwK2I/7
 HarbVi2rrENIvU5gc9AsBvdYpo+qJiK2RI4nIVSmetuv2xJZpGP38O2WVwDmHnOWtNIi
 xngQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796814608; x=1797419408;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Eb7LQsxdiug0loYOSUx14F761U9cFV62R3XMZAoielE=;
 b=BfKBpjFpPq/KhwtS4H+xXF+zFTS39oZznvHUzuMhOlvR5M203Ne65QuIp0w1LgddVA
 eg3naCEUVn5hMSqkC5RR3oS4rzy59oakvRiuCs23UiFcYN6JPbJ3PPIJ34piK95lklv3
 FuGBgq3lAFdCNl1TE0DuibZnjVpMYBltInsWNe1cPs/eLM38RpNVIEznYj4eFbnSx+Ux
 iobgpuu+i/FI0+NF9W7Gu/n+7fy53YP8Hv4zFHwO/K1bysGMeN22DqicVXdjxjFwUhHX
 HxSh83KC2FEUwjlT1ixg8HR8xy8FtZ4HnChYRn1EgCvBlMDFkxY0J6eTqktiZbNMKLDz
 mxFA==
X-Gm-Message-State: APuU4Z/hVlqCA/SJxUK6NSU8dlA7wZXO7wk3BzRrgAJwA1kNcGgdVekf
 BjnBWaJMtkmFegsR4xRmfQrnM67Jdm2+N2lIqu2shAdLZsh/gjLVcXoYbz4q3PKlLvo=
X-Gm-Gg: AZFdTZfbzq0V2RpdIuO/5dm9hyEbfzdHThugqxD+zoTMFeIgvDzf/35+o7XPxbtgDAT
 f4GltpdwrAKDHLhs7fxMGjkL61dBWZGL8feMUNSOe9Lsyrb+Xknh9TKN/r9ytFH2JIU2nZLkzC7
 vDBtU4PreEoyubEMmiJKQFK3GAZnQ76GfbgkjDQvtYGK3sr3hib+VBoJ1OoM5uhxNYnxERbf82+
 JjguAf/9ymPsqOuNlbL4zzdGPxaK97Rctn1JdF1r5z6Cpp5KTHCxuZFCuTtFgqeJY+F76Eg9WYf
 wqPHulE3ucsKu6i5mRX4S945CrQsx/JLWkuLn8mSu6vQuWq+ZmS7KMxCExFamEIDTufkBq758Xp
 DJrbtX/v6BI2hydycIeA2r6+4SvOzO4eyRWVEIvBfLrUxAdwvxbQqgYot1bHA24ur0SFMlmHu7J
 63XpWTOgADdEDy7elRCOAonMBG3A2Ss73P7p/cLLGALtSFFakmOJ04sqf2KFG+MWG6DU1gqAGm7
 NOPMYPdjaZ675xw7KbHJXRmDUh0MNR3guotjgE3h5IyjMuMY49nSQuaGGrCt/4J0pAQUR+cIl1g
 pokgym/y8ZE5vAakTzA2HcIJoLOM3w==
X-Received: by 2002:a05:600c:8b62:b0:4bb:56bb:1196 with SMTP id
 5b1f17b1804b1-4bc0ed40fbfmr45664915e9.23.1796814608012; 
 Wed, 09 Dec 2026 03:10:08 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d999a7sm37125225e9.6.2026.12.09.03.10.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 03:10:07 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 0E4F85F892;
 Wed, 09 Dec 2026 11:10:05 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org,  Paolo Bonzini <pbonzini@redhat.com>,  Richard
 Henderson <richard.henderson@linaro.org>,  Philippe =?utf-8?Q?Mathieu-Dau?=
 =?utf-8?Q?d=C3=A9?=
 <philmd@oss.qualcomm.com>,  Fabiano Rosas <farosas@suse.de>,  Laurent
 Vivier <lvivier@redhat.com>,  Alexander Graf <agraf@csgraf.de>,  Peter
 Maydell <peter.maydell@linaro.org>,  Pedro Barbuda
 <pbarbuda@microsoft.com>,  Mohamed Mediouni <mohamed@unpredictable.fr>,
 Zhao Liu <zhao1.liu@intel.com>,  Roman Bolshakov <rbolshakov@ddn.com>,
 Phil Dennis-Jordan <phil@philjordan.eu>,  Reinoud Zandijk
 <reinoud@netbsd.org>,  "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,  Alistair Francis
 <alistair.francis@wdc.com>,  Weiwei Li <liwei1518@gmail.com>,  Daniel
 Henrique Barboza <daniel.barboza@oss.qualcomm.com>,  LIU Zhiwei
 <zhiwei_liu@linux.alibaba.com>,  Chao Liu <chao.liu@processmission.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,  David Hildenbrand
 <david@kernel.org>,  Cornelia Huck <cohuck@redhat.com>,  Eric Farman
 <farman@linux.ibm.com>,  Matthew Rosato <mjrosato@linux.ibm.com>,  Mark
 Cave-Ayland <mark.cave-ayland@ilande.co.uk>,  Artyom Tarasenko
 <atar4qemu@gmail.com>,  kvm@vger.kernel.org,  qemu-arm@nongnu.org,
 qemu-riscv@nongnu.org,  qemu-s390x@nongnu.org
Subject: Re: [PATCH v2] pcie: block DMA access to ECAM
In-Reply-To: <1e5513374ad5a11502dec507f626a24325ec23ae.1796772056.git.mst@redhat.com>
 (Michael S. Tsirkin's message of "Tue, 8 Dec 2026 18:23:35 -0500")
References: <1e5513374ad5a11502dec507f626a24325ec23ae.1796772056.git.mst@redhat.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Wed, 09 Dec 2026 11:10:04 +0000
Message-ID: <87se06ogkz.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x336.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Michael S. Tsirkin" <mst@redhat.com> writes:

> PCIe devices normally should not be able to target the ECAM with DMA:
> the PCI express spec says things like (emphasis mine):
>     For those systems that implement the ECAM, the PCI Express Host
>     Bridge is required to translate the memory-mapped PCI Express
>     Configuration Space *accesses from the host processor* to PCI Express
>     configuration transactions.
>
> But in QEMU, the ECAM is just MMIO, and QEMU is using same access rules
> for devices as for the CPU (esp when no IOMMU).  Thus, any device that
> can issue a memory access can corrupt PCI config, triggering things like
> reset,hotplug etc which we never envisioned to be device-triggerable.
>
> To fix, add is_cpu flag to MemTxAttrs, make CPU accesses set it, and
> make ECAM reject accesses without it.  This way, device accesses to ECAM
> fail like they do on real hardware.
>
> Fixes: a9f49946113 ("pcie_host: pcie_host: introduce pcie_host to handle =
MMIO for pcie extended config space")
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4895
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/5140
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4521
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4522
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4088

I think those fixes need to be Resolves: for the bug links.

> Message-Id: <f43e22af81d1f9d88df0a5172df08ac51e6f8d5d.1796751647.git.mst@=
redhat.com>
> CVE: CVE-2026-144214
> AI-used-for: code
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> ---
>
> Changes from v1:
>  is_dma->is_cpu + set it on all cpu paths
>
> The patch is much more intrusive now.
> Let's see what Peter comes up with, before we
> decide.
>
>  include/exec/memattrs.h       |  3 +++
>  include/system/dma.h          |  1 +
>  target/i386/cpu.h             |  3 ++-
>  accel/kvm/kvm-all.c           |  5 ++++-
>  accel/tcg/cputlb.c            |  1 +
>  gdbstub/system.c              |  3 ++-
>  hw/pci/pcie_host.c            | 17 +++++++++++++++++
>  system/qtest.c                | 26 +++++++++++++-------------
>  target/arm/hvf/hvf.c          |  4 ++--
>  target/arm/whpx/whpx-all.c    |  4 ++--
>  target/i386/hvf/hvf.c         |  2 +-
>  target/i386/nvmm/nvmm-all.c   |  4 ++--
>  target/i386/whpx/whpx-all.c   |  2 +-
>  target/microblaze/op_helper.c |  4 ++--
>  target/riscv/kvm/kvm-cpu.c    |  2 +-
>  target/s390x/diag.c           |  4 ++--
>  target/sparc/ldst_helper.c    | 20 ++++++++++----------
>  17 files changed, 66 insertions(+), 39 deletions(-)
>
> diff --git a/include/exec/memattrs.h b/include/exec/memattrs.h
> index 52ee9552491..b0d22e6b185 100644
> --- a/include/exec/memattrs.h
> +++ b/include/exec/memattrs.h
> @@ -48,6 +48,8 @@ typedef struct MemTxAttrs {
>      unsigned int debug:1;
>      /* Requester ID (for MSI for example) */
>      unsigned int requester_id:16;
> +    /* Access by CPU (as opposed to device DMA) */
> +    unsigned int is_cpu:1;
>=20=20
>      /*
>       * PID (PCI PASID) support: Limited to 8 bits process identifier.
> @@ -78,6 +80,7 @@ QEMU_BUILD_BUG_ON(sizeof(MemTxAttrs) > 8);
>   * from "didn't specify" if necessary).
>   */
>  #define MEMTXATTRS_UNSPECIFIED ((MemTxAttrs) { .unspecified =3D true })
> +#define MEMTXATTRS_CPU ((MemTxAttrs) { .is_cpu =3D 1, .unspecified =3D t=
rue })
>=20=20
>  /* New-style MMIO accessors can indicate that the transaction failed.
>   * A zero (MEMTX_OK) response means success; anything else is a failure
> diff --git a/include/system/dma.h b/include/system/dma.h
> index 82e7ad54374..c1e5652716a 100644
> --- a/include/system/dma.h
> +++ b/include/system/dma.h
> @@ -84,6 +84,7 @@ static inline MemTxResult dma_memory_rw_relaxed(Address=
Space *as,
>                                                  DMADirection dir,
>                                                  MemTxAttrs attrs)
>  {
> +    attrs.is_cpu =3D 0;
>      return address_space_rw(as, addr, attrs,
>                              buf, len, dir =3D=3D DMA_DIRECTION_FROM_DEVI=
CE);
>  }
> diff --git a/target/i386/cpu.h b/target/i386/cpu.h
> index 3945e90371b..a23d9559325 100644
> --- a/target/i386/cpu.h
> +++ b/target/i386/cpu.h
> @@ -2898,7 +2898,8 @@ static inline uint32_t cpu_compute_eflags(CPUX86Sta=
te *env)
>=20=20
>  static inline MemTxAttrs cpu_get_mem_attrs(CPUX86State *env)
>  {
> -    return ((MemTxAttrs) { .secure =3D (env->hflags & HF_SMM_MASK) !=3D =
0 });
> +    return ((MemTxAttrs) { .secure =3D (env->hflags & HF_SMM_MASK) !=3D =
0,
> +                           .is_cpu =3D 1 });
>  }
>=20=20
>  static inline int32_t x86_get_a20_mask(CPUX86State *env)
> diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
> index 411f28dde21..bdb65b4d837 100644
> --- a/accel/kvm/kvm-all.c
> +++ b/accel/kvm/kvm-all.c
> @@ -3144,6 +3144,8 @@ static void kvm_handle_io(uint16_t port, MemTxAttrs=
 attrs, void *data, int direc
>      int i;
>      uint8_t *ptr =3D data;
>=20=20
> +    /* The vCPU is performing the access */
> +    attrs.is_cpu =3D 1;
>      for (i =3D 0; i < count; i++) {
>          address_space_rw(&address_space_io, port, attrs,
>                           ptr, size,
> @@ -3543,7 +3545,8 @@ int kvm_cpu_exec(CPUState *cpu)
>              ret =3D 0;
>              break;
>          case KVM_EXIT_MMIO:
> -            /* Called outside BQL */
> +            /* Called outside BQL. The vCPU is performing the access. */
> +            attrs.is_cpu =3D 1;
>              address_space_rw(&address_space_memory,
>                               run->mmio.phys_addr, attrs,
>                               run->mmio.data,
> diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
> index d79eae58df8..ecd31a52982 100644
> --- a/accel/tcg/cputlb.c
> +++ b/accel/tcg/cputlb.c
> @@ -1149,6 +1149,7 @@ void tlb_set_page_with_attrs(CPUState *cpu, vaddr a=
ddr,
>                               hwaddr paddr, MemTxAttrs attrs, int prot,
>                               int mmu_idx, vaddr size)
>  {
> +    attrs.is_cpu =3D 1;
>      CPUTLBEntryFull full =3D {
>          .phys_addr =3D paddr,
>          .attrs =3D attrs,
> diff --git a/gdbstub/system.c b/gdbstub/system.c
> index 8a1cdb11db3..29bfa775470 100644
> --- a/gdbstub/system.c
> +++ b/gdbstub/system.c
> @@ -459,8 +459,9 @@ int gdb_target_memory_rw_debug(CPUState *cpu, hwaddr =
addr,
>                                 uint8_t *buf, int len, bool is_write)
>  {
>      if (phy_memory_mode) {
> +        MemTxAttrs attrs =3D { .debug =3D 1 };
>          MemTxResult res =3D address_space_rw(&address_space_memory, addr,
> -                                           MEMTXATTRS_UNSPECIFIED, buf, =
len,
> +                                           attrs, buf, len,
>                                             is_write);
>          return res =3D=3D MEMTX_OK ? 0 : -1;
>      }
> diff --git a/hw/pci/pcie_host.c b/hw/pci/pcie_host.c
> index 3717e1a0861..29d911c9241 100644
> --- a/hw/pci/pcie_host.c
> +++ b/hw/pci/pcie_host.c
> @@ -22,6 +22,7 @@
>  #include "qemu/osdep.h"
>  #include "hw/pci/pci_device.h"
>  #include "hw/pci/pcie_host.h"
> +#include "qemu/log.h"
>  #include "qemu/module.h"
>=20=20
>  /* a helper function to get a PCIDevice for a given mmconfig address */
> @@ -67,10 +68,26 @@ static uint64_t pcie_mmcfg_data_read(void *opaque,
>      return pci_host_config_read_common(pci_dev, addr, limit, len);
>  }
>=20=20
> +static bool pcie_mmcfg_accepts(void *opaque, hwaddr addr,
> +                                     unsigned size, bool is_write,
> +                                     MemTxAttrs attrs)
> +{
> +    bool ok =3D attrs.is_cpu || attrs.debug;
> +
> +    if (!ok) {
> +        qemu_log_mask(LOG_GUEST_ERROR,
> +                      "pcie_mmcfg: DMA access to ECAM "
> +                      "(offset 0x%"HWADDR_PRIx", size %u, is_write %d) r=
ejected\n",
> +                      addr, size, is_write);
> +    }
> +    return ok;
> +}
> +
>  static const MemoryRegionOps pcie_mmcfg_ops =3D {
>      .read =3D pcie_mmcfg_data_read,
>      .write =3D pcie_mmcfg_data_write,
>      .endianness =3D DEVICE_LITTLE_ENDIAN,
> +    .valid.accepts =3D pcie_mmcfg_accepts,
>  };
>=20=20
>  static void pcie_host_init(Object *obj)
> diff --git a/system/qtest.c b/system/qtest.c
> index 5ff3f9f27d8..e3b203717b3 100644
> --- a/system/qtest.c
> +++ b/system/qtest.c
> @@ -537,22 +537,22 @@ static void qtest_process_command(CharFrontend *chr=
, gchar **words)
>=20=20
>          if (words[0][5] =3D=3D 'b') {
>              uint8_t data =3D value;
> -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIF=
IED,
> +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                  &data, 1);
>          } else if (words[0][5] =3D=3D 'w') {
>              uint16_t data =3D value;
>              tswap16s(&data);
> -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIF=
IED,
> +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                  &data, 2);
>          } else if (words[0][5] =3D=3D 'l') {
>              uint32_t data =3D value;
>              tswap32s(&data);
> -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIF=
IED,
> +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                  &data, 4);
>          } else if (words[0][5] =3D=3D 'q') {
>              uint64_t data =3D value;
>              tswap64s(&data);
> -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIF=
IED,
> +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                  &data, 8);
>          }
>          qtest_send(chr, "OK\n");
> @@ -570,21 +570,21 @@ static void qtest_process_command(CharFrontend *chr=
, gchar **words)
>=20=20
>          if (words[0][4] =3D=3D 'b') {
>              uint8_t data;
> -            address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFI=
ED,
> +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                 &data, 1);
>              value =3D data;
>          } else if (words[0][4] =3D=3D 'w') {
>              uint16_t data;
> -            address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFI=
ED,
> +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                 &data, 2);
>              value =3D tswap16(data);
>          } else if (words[0][4] =3D=3D 'l') {
>              uint32_t data;
> -            address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFI=
ED,
> +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                 &data, 4);
>              value =3D tswap32(data);
>          } else if (words[0][4] =3D=3D 'q') {
> -            address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFI=
ED,
> +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                 &value, 8);
>              tswap64s(&value);
>          }
> @@ -604,7 +604,7 @@ static void qtest_process_command(CharFrontend *chr, =
gchar **words)
>          g_assert(len);
>=20=20
>          data =3D g_malloc(len);
> -        address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED, =
data,
> +        address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU, data,
>                             len);
>=20=20
>          enc =3D qemu_hexdump_line(NULL, data, len, 0, 0);
> @@ -625,7 +625,7 @@ static void qtest_process_command(CharFrontend *chr, =
gchar **words)
>          g_assert(ret =3D=3D 0);
>=20=20
>          data =3D g_malloc(len);
> -        address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED, =
data,
> +        address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU, data,
>                             len);
>          b64_data =3D g_base64_encode(data, len);
>          qtest_sendf(chr, "OK %s\n", b64_data);
> @@ -659,7 +659,7 @@ static void qtest_process_command(CharFrontend *chr, =
gchar **words)
>                  data[i] =3D 0;
>              }
>          }
> -        address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,=
 data,
> +        address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU, data,
>                              len);
>          g_free(data);
>=20=20
> @@ -681,7 +681,7 @@ static void qtest_process_command(CharFrontend *chr, =
gchar **words)
>          if (len) {
>              data =3D g_malloc(len);
>              memset(data, pattern, len);
> -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIF=
IED,
> +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                  data, len);
>              g_free(data);
>          }
> @@ -714,7 +714,7 @@ static void qtest_process_command(CharFrontend *chr, =
gchar **words)
>              out_len =3D MIN(out_len, len);
>          }
>=20=20
> -        address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,=
 data,
> +        address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU, data,
>                              out_len);
>=20=20
>          qtest_send(chr, "OK\n");
> diff --git a/target/arm/hvf/hvf.c b/target/arm/hvf/hvf.c
> index 4334ff866d4..80d90f3f7e3 100644
> --- a/target/arm/hvf/hvf.c
> +++ b/target/arm/hvf/hvf.c
> @@ -2464,9 +2464,9 @@ static int hvf_handle_exception(CPUState *cpu, hv_v=
cpu_exit_exception_t *excp)
>           */
>          if (iswrite) {
>              val =3D hvf_get_reg(cpu, srt);
> -            address_space_write(as, ipa, MEMTXATTRS_UNSPECIFIED, &val, l=
en);
> +            address_space_write(as, ipa, MEMTXATTRS_CPU, &val, len);
>          } else {
> -            address_space_read(as, ipa, MEMTXATTRS_UNSPECIFIED, &val, le=
n);
> +            address_space_read(as, ipa, MEMTXATTRS_CPU, &val, len);
>              if (sse) {
>                  val =3D sextract64(val, 0, len * 8);
>              }
> diff --git a/target/arm/whpx/whpx-all.c b/target/arm/whpx/whpx-all.c
> index ded42c980ba..a5f3a123197 100644
> --- a/target/arm/whpx/whpx-all.c
> +++ b/target/arm/whpx/whpx-all.c
> @@ -371,11 +371,11 @@ static int whpx_handle_mmio(CPUState *cpu, WHV_MEMO=
RY_ACCESS_CONTEXT *ctx)
>          val =3D whpx_get_gp_reg(cpu, srt);
>          address_space_write(&address_space_memory,
>                              ctx->Gpa,
> -                            MEMTXATTRS_UNSPECIFIED, &val, len);
> +                            MEMTXATTRS_CPU, &val, len);
>      } else {
>          address_space_read(&address_space_memory,
>                             ctx->Gpa,
> -                           MEMTXATTRS_UNSPECIFIED, &val, len);
> +                           MEMTXATTRS_CPU, &val, len);
>          if (sse) {
>              val =3D sextract64(val, 0, len * 8);
>          }
> diff --git a/target/i386/hvf/hvf.c b/target/i386/hvf/hvf.c
> index 150598418e2..ae8da3e841b 100644
> --- a/target/i386/hvf/hvf.c
> +++ b/target/i386/hvf/hvf.c
> @@ -112,7 +112,7 @@ void hvf_handle_io(CPUState *env, uint16_t port, void=
 *buffer,
>      uint8_t *ptr =3D buffer;
>=20=20
>      for (i =3D 0; i < count; i++) {
> -        address_space_rw(&address_space_io, port, MEMTXATTRS_UNSPECIFIED,
> +        address_space_rw(&address_space_io, port, MEMTXATTRS_CPU,
>                           ptr, size,
>                           direction);
>          ptr +=3D size;
> diff --git a/target/i386/nvmm/nvmm-all.c b/target/i386/nvmm/nvmm-all.c
> index 8a1af35ed32..b2c551d9322 100644
> --- a/target/i386/nvmm/nvmm-all.c
> +++ b/target/i386/nvmm/nvmm-all.c
> @@ -500,7 +500,7 @@ nvmm_vcpu_post_run(CPUState *cpu, struct nvmm_vcpu_ex=
it *exit)
>  static void
>  nvmm_io_callback(struct nvmm_io *io)
>  {
> -    MemTxAttrs attrs =3D { 0 };
> +    MemTxAttrs attrs =3D { .is_cpu =3D 1 };
>      int ret;
>=20=20
>      ret =3D address_space_rw(&address_space_io, io->port, attrs, io->dat=
a,
> @@ -519,7 +519,7 @@ static void
>  nvmm_mem_callback(struct nvmm_mem *mem)
>  {
>      /* TODO: Get CPUState via mem->vcpu? */
> -    address_space_rw(&address_space_memory, mem->gpa, MEMTXATTRS_UNSPECI=
FIED,
> +    address_space_rw(&address_space_memory, mem->gpa, MEMTXATTRS_CPU,
>                       mem->data, mem->size, mem->write);
>=20=20
>      /* Needed, otherwise infinite loop. */
> diff --git a/target/i386/whpx/whpx-all.c b/target/i386/whpx/whpx-all.c
> index df1c772eb30..70a14ab3719 100644
> --- a/target/i386/whpx/whpx-all.c
> +++ b/target/i386/whpx/whpx-all.c
> @@ -1174,7 +1174,7 @@ static void handle_io(CPUState *env, uint16_t port,=
 void *buffer,
>      uint8_t *ptr =3D buffer;
>=20=20
>      for (i =3D 0; i < count; i++) {
> -        address_space_rw(&address_space_io, port, MEMTXATTRS_UNSPECIFIED,
> +        address_space_rw(&address_space_io, port, MEMTXATTRS_CPU,
>                           ptr, size,
>                           direction);
>          ptr +=3D size;
> diff --git a/target/microblaze/op_helper.c b/target/microblaze/op_helper.c
> index eb244faa7ee..38455d74355 100644
> --- a/target/microblaze/op_helper.c
> +++ b/target/microblaze/op_helper.c
> @@ -463,7 +463,7 @@ uint32_t HELPER(NAME)(CPUMBState *env, uint64_t ea)  =
                   \
>  {                                                                       \
>      CPUState *cs =3D env_cpu(env);                                      =
  \
>      MemTxResult txres;                                                  \
> -    TYPE ret =3D FUNC(cs->as, ea, MEMTXATTRS_UNSPECIFIED, &txres);      =
  \
> +    TYPE ret =3D FUNC(cs->as, ea, MEMTXATTRS_CPU, &txres);        \
>      if (unlikely(txres !=3D MEMTX_OK)) {                                =
  \
>          mb_transaction_failed_internal(cs, ea, ea, sizeof(TYPE),        \
>                                         MMU_DATA_LOAD, GETPC());         \
> @@ -482,7 +482,7 @@ void HELPER(NAME)(CPUMBState *env, uint32_t data, uin=
t64_t ea)          \
>  {                                                                       \
>      CPUState *cs =3D env_cpu(env);                                      =
  \
>      MemTxResult txres;                                                  \
> -    FUNC(cs->as, ea, data, MEMTXATTRS_UNSPECIFIED, &txres);             \
> +    FUNC(cs->as, ea, data, MEMTXATTRS_CPU, &txres);             \
>      if (unlikely(txres !=3D MEMTX_OK)) {                                =
  \
>          mb_transaction_failed_internal(cs, ea, ea, sizeof(TYPE),        \
>                                         MMU_DATA_STORE, GETPC());        \
> diff --git a/target/riscv/kvm/kvm-cpu.c b/target/riscv/kvm/kvm-cpu.c
> index 32f18a1589f..188d513e62b 100644
> --- a/target/riscv/kvm/kvm-cpu.c
> +++ b/target/riscv/kvm/kvm-cpu.c
> @@ -1688,7 +1688,7 @@ bool kvm_arch_stop_on_emulation_error(CPUState *cs)
>=20=20
>  static void kvm_riscv_handle_sbi_dbcn(CPUState *cs, struct kvm_run *run)
>  {
> -    const MemTxAttrs attrs =3D MEMTXATTRS_UNSPECIFIED;
> +    const MemTxAttrs attrs =3D MEMTXATTRS_CPU;
>      g_autofree uint8_t *buf =3D NULL;
>      RISCVCPU *cpu =3D RISCV_CPU(cs);
>      target_ulong num_bytes;
> diff --git a/target/s390x/diag.c b/target/s390x/diag.c
> index f465a2eed23..bccdadbe4a1 100644
> --- a/target/s390x/diag.c
> +++ b/target/s390x/diag.c
> @@ -90,7 +90,7 @@ static void s390_ipl_read(CPUS390XState *env, uint64_t =
addr,
>          s390_cpu_pv_mem_read(env_archcpu(env), 0, data, size);
>      } else {
>          address_space_read(cpu_get_address_space(env_cpu(env), 0), addr,
> -                           MEMTXATTRS_UNSPECIFIED, data, size);
> +                           MEMTXATTRS_CPU, data, size);
>      }
>  }
>=20=20
> @@ -101,7 +101,7 @@ static void s390_ipl_write(CPUS390XState *env, uint64=
_t addr,
>          s390_cpu_pv_mem_write(env_archcpu(env), 0, data, size);
>      } else {
>          address_space_write(cpu_get_address_space(env_cpu(env), 0), addr,
> -                            MEMTXATTRS_UNSPECIFIED, data, size);
> +                            MEMTXATTRS_CPU, data, size);
>      }
>  }
>=20=20
> diff --git a/target/sparc/ldst_helper.c b/target/sparc/ldst_helper.c
> index 74d9cc1c966..d3fe626254b 100644
> --- a/target/sparc/ldst_helper.c
> +++ b/target/sparc/ldst_helper.c
> @@ -704,20 +704,20 @@ uint64_t HELPER(ld_asi)(CPUSPARCState *env, target_=
ulong addr,
>          switch (size) {
>          case 1:
>              ret =3D address_space_ldub(cs->as, access_addr,
> -                                     MEMTXATTRS_UNSPECIFIED, &result);
> +                                     MEMTXATTRS_CPU, &result);
>              break;
>          case 2:
>              ret =3D address_space_lduw_be(cs->as, access_addr,
> -                                        MEMTXATTRS_UNSPECIFIED, &result);
> +                                        MEMTXATTRS_CPU, &result);
>              break;
>          default:
>          case 4:
>              ret =3D address_space_ldl_be(cs->as, access_addr,
> -                                       MEMTXATTRS_UNSPECIFIED, &result);
> +                                       MEMTXATTRS_CPU, &result);
>              break;
>          case 8:
>              ret =3D address_space_ldq_be(cs->as, access_addr,
> -                                       MEMTXATTRS_UNSPECIFIED, &result);
> +                                       MEMTXATTRS_CPU, &result);
>              break;
>          }
>=20=20
> @@ -880,7 +880,7 @@ void HELPER(st_asi)(CPUSPARCState *env, target_ulong =
addr, uint64_t val,
>=20=20
>                  env->mxccdata[i] =3D address_space_ldq_be(cs->as,
>                                                          access_addr,
> -                                                        MEMTXATTRS_UNSPE=
CIFIED,
> +                                                        MEMTXATTRS_CPU,
>                                                          &result);
>                  if (result !=3D MEMTX_OK) {
>                      /* TODO: investigate whether this is the right behav=
iour */
> @@ -907,7 +907,7 @@ void HELPER(st_asi)(CPUSPARCState *env, target_ulong =
addr, uint64_t val,
>                  hwaddr access_addr =3D (env->mxccregs[1] & 0xffffffffULL=
) + 8 * i;
>=20=20
>                  address_space_stq_be(cs->as, access_addr, env->mxccdata[=
i],
> -                                     MEMTXATTRS_UNSPECIFIED, &result);
> +                                     MEMTXATTRS_CPU, &result);
>=20=20
>                  if (result !=3D MEMTX_OK) {
>                      /* TODO: investigate whether this is the right behav=
iour */
> @@ -1069,20 +1069,20 @@ void HELPER(st_asi)(CPUSPARCState *env, target_ul=
ong addr, uint64_t val,
>              switch (size) {
>              case 1:
>                  address_space_stb(cs->as, access_addr, val,
> -                                  MEMTXATTRS_UNSPECIFIED, &result);
> +                                  MEMTXATTRS_CPU, &result);
>                  break;
>              case 2:
>                  address_space_stw_be(cs->as, access_addr, val,
> -                                     MEMTXATTRS_UNSPECIFIED, &result);
> +                                     MEMTXATTRS_CPU, &result);
>                  break;
>              case 4:
>              default:
>                  address_space_stl_be(cs->as, access_addr, val,
> -                                     MEMTXATTRS_UNSPECIFIED, &result);
> +                                     MEMTXATTRS_CPU, &result);
>                  break;
>              case 8:
>                  address_space_stq_be(cs->as, access_addr, val,
> -                                     MEMTXATTRS_UNSPECIFIED, &result);
> +                                     MEMTXATTRS_CPU, &result);
>                  break;
>              }
>              if (result !=3D MEMTX_OK) {

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

