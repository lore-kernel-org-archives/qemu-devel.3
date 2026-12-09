Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A3F606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GZc4enMq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iQCH877B
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbFKf-0003IP-ID; Wed, 09 Dec 2026 05:55:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xbFKW-0003H2-SN
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 05:55:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xbFKS-0006yI-3F
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 05:55:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796813720;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=gYrW23gfrcnrk4zCxJtYnCr6m00uZoH17XWg/1xCeu0=;
 b=GZc4enMqx5/2NXyZHlQEOTcgiRCvJyWAuB2xCFKQR3DgxsYyyhU9U4+R/E+1UiuvXu5Yw6
 geAHc27zEVrILS27Q4KSuitmrdZvDa7C7rH1l4lK7TL324iiIyoVIm/i+Xw/VfkmK7Vp6Z
 4kva5C5kEe2CwdipDvPUphZyApGVTzY=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-635-IQCEkUgxNDCKiVUt5Aeu3g-1; Wed, 9 Dec 2026 10:55:16 +0000
X-MC-Unique: IQCEkUgxNDCKiVUt5Aeu3g-1
X-Mimecast-MFC-AGG-ID: IQCEkUgxNDCKiVUt5Aeu3g_1796813715
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bc07bcb7ebso5045635e9.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 02:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796813715; x=1797418515; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gYrW23gfrcnrk4zCxJtYnCr6m00uZoH17XWg/1xCeu0=;
 b=iQCH877BnaD5gNz3yCMIlYogBLn+vOk38PZX91NwR4phdr5TyK5d6r3comzCG8CIB6
 qUDAgHWruWjxFmJFA6UHFKzUbbWcq0Q8fgjXEzp+O6WHuwd1aQ/A1WCFz9+TWFiYdpPq
 Hfso6JvFHhivgepKzjRStJ0ilzPaPzw282NttbDoKkrhnfFrybxf9gyNQwBGzDE0SoNz
 pVfyUioOnPFqI1gq80wz4jEeRopUB9G8CZPdNiMcZlUAkFLK90EZ9wayouMCVDBHM5yx
 +yzqmPCnq6pnzzWtWPicEvG+iwWwquiobRr6kbIiY1MzobMYAbxGr1z65TPAqglmPkOE
 7+SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796813715; x=1797418515;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=gYrW23gfrcnrk4zCxJtYnCr6m00uZoH17XWg/1xCeu0=;
 b=FzexP0KGCwi+MKiil+XnR0P+OpDKxhq/t11t5YO9xXoxQfMErEHDWkcUZCtV7ISuQZ
 yx35/vBFdycanQJAs4U2rKr4NFx4/GFUyhEZYIgc/jnWUQ+RYLtKvuXz5rHhkrPwQhvn
 M2Dr7OdO2SDDMZ5p1MQAmclPtsZi1VAtpwntxknytUmPY5meitS3EQMRrpIgij+C7ioT
 igZfJCQ6iGUBm21BDTJk1KJk7PJwhyaZNQJRzS7inGXvdDD7+WrtS3/cuied7LIxFCZV
 8DcmlJru6yGWxbz0EyDBr505Qgak5RJvjvXAdQAWC3fqqqE/22qRV62t2NfFC7OcwDqB
 qyXQ==
X-Gm-Message-State: APuU4Z9ufjYx32jjnr94xlra2HlKgvgTDr5K0XZ2ZSFnma54+1ZnL0JB
 vHJiEB4CsO3hh26C4pU3mK66Tt/5D145e8U/c+vk/2acjZCj0ZDrR0xNfeeaLcRVy+jVjuBW7Hr
 kMnQpWlLnC+YaebGeNQUdYiIpiRJ2U1QslCFyCG6pL6zoQDVqDisJhNAB
X-Gm-Gg: AZFdTZeKvoqmFy7tIFvW4/8X9xsANvj2a09P7awR8gSI6ev1QJvFzk7g3eEy8+bwRQU
 w1JcX8v6ggVlO11MUSBRYEAaXOHB+T239fnJXVQVEGtdhsxeP/ZJGeRj3RiZMiuJBX+Ir3s3a0s
 BDszPZXpYnvmn7zFO94gplrmo2y1PB2J/d+W+x6fAcLcon8qxp3jT5P1Ywx6SlcetAwI1UATsg0
 MWcwEAOc+sRaIDHh6SQ1HHyWSgxg4C5xEfz7BcVvrOJKRec06o72yiCPLd5AJP/PKTzIvJwv5pr
 RUsIPJCvv/v6bGB5GoI45i1d0C+/ZVSf8fzhTG/dP+0nvrKWlyuVZx8Tz+Iifn9tnC8coseaIBZ
 5uJGigKMQ7He5ieVRE4L6TCO1nX9JF+RzELjmuZlP
X-Received: by 2002:a05:600c:5253:b0:4bb:5e8a:7c9c with SMTP id
 5b1f17b1804b1-4bc06c688d3mr128188445e9.7.1796813714996; 
 Wed, 09 Dec 2026 02:55:14 -0800 (PST)
X-Received: by 2002:a05:600c:5253:b0:4bb:5e8a:7c9c with SMTP id
 5b1f17b1804b1-4bc06c688d3mr128187945e9.7.1796813714363; 
 Wed, 09 Dec 2026 02:55:14 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029e6baf4sm5319419f8f.53.2026.12.09.02.55.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 02:55:13 -0800 (PST)
Date: Wed, 9 Dec 2026 05:55:09 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Alexander Graf <agraf@csgraf.de>, Peter Maydell <peter.maydell@linaro.org>,
 Pedro Barbuda <pbarbuda@microsoft.com>,
 Mohamed Mediouni <mohamed@unpredictable.fr>,
 Zhao Liu <zhao1.liu@intel.com>, Roman Bolshakov <rbolshakov@ddn.com>,
 Phil Dennis-Jordan <phil@philjordan.eu>,
 Reinoud Zandijk <reinoud@netbsd.org>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>, David Hildenbrand <david@kernel.org>,
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>,
 Matthew Rosato <mjrosato@linux.ibm.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Artyom Tarasenko <atar4qemu@gmail.com>, kvm@vger.kernel.org,
 qemu-arm@nongnu.org, qemu-riscv@nongnu.org, qemu-s390x@nongnu.org
Subject: Re: [PATCH v2] pcie: block DMA access to ECAM
Message-ID: <20261209054638-mutt-send-email-mst@kernel.org>
References: <1e5513374ad5a11502dec507f626a24325ec23ae.1796772056.git.mst@redhat.com>
 <a8ddba10-bcf9-43bb-bfeb-0c8241ff807d@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a8ddba10-bcf9-43bb-bfeb-0c8241ff807d@oss.qualcomm.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 08:14:54AM +0100, Philippe Mathieu-Daudé wrote:
> Hi Michael,
> 
> On 9/12/26 00:23, Michael S. Tsirkin wrote:
> > PCIe devices normally should not be able to target the ECAM with DMA:
> > the PCI express spec says things like (emphasis mine):
> >      For those systems that implement the ECAM, the PCI Express Host
> >      Bridge is required to translate the memory-mapped PCI Express
> >      Configuration Space *accesses from the host processor* to PCI Express
> >      configuration transactions.
> > 
> > But in QEMU, the ECAM is just MMIO, and QEMU is using same access rules
> > for devices as for the CPU (esp when no IOMMU).  Thus, any device that
> > can issue a memory access can corrupt PCI config, triggering things like
> > reset,hotplug etc which we never envisioned to be device-triggerable.
> > 
> > To fix, add is_cpu flag to MemTxAttrs, make CPU accesses set it, and
> > make ECAM reject accesses without it.  This way, device accesses to ECAM
> > fail like they do on real hardware.
> > 
> > Fixes: a9f49946113 ("pcie_host: pcie_host: introduce pcie_host to handle MMIO for pcie extended config space")
> > Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4895
> > Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/5140
> > Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4521
> > Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4522
> > Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4088
> > Message-Id: <f43e22af81d1f9d88df0a5172df08ac51e6f8d5d.1796751647.git.mst@redhat.com>
> > CVE: CVE-2026-144214
> > AI-used-for: code
> > Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> > ---
> > 
> > Changes from v1:
> >   is_dma->is_cpu + set it on all cpu paths
> > 
> > The patch is much more intrusive now.
> > Let's see what Peter comes up with, before we
> > decide.
> > 
> >   include/exec/memattrs.h       |  3 +++
> >   include/system/dma.h          |  1 +
> >   target/i386/cpu.h             |  3 ++-
> >   accel/kvm/kvm-all.c           |  5 ++++-
> >   accel/tcg/cputlb.c            |  1 +
> >   gdbstub/system.c              |  3 ++-
> >   hw/pci/pcie_host.c            | 17 +++++++++++++++++
> >   system/qtest.c                | 26 +++++++++++++-------------
> >   target/arm/hvf/hvf.c          |  4 ++--
> >   target/arm/whpx/whpx-all.c    |  4 ++--
> >   target/i386/hvf/hvf.c         |  2 +-
> >   target/i386/nvmm/nvmm-all.c   |  4 ++--
> >   target/i386/whpx/whpx-all.c   |  2 +-
> 
> HW accels make sense to prevent security abuses.
> 
> >   target/microblaze/op_helper.c |  4 ++--
> >   target/riscv/kvm/kvm-cpu.c    |  2 +-
> >   target/s390x/diag.c           |  4 ++--
> >   target/sparc/ldst_helper.c    | 20 ++++++++++----------
> >   17 files changed, 66 insertions(+), 39 deletions(-)
> > 
> > diff --git a/include/exec/memattrs.h b/include/exec/memattrs.h
> > index 52ee9552491..b0d22e6b185 100644
> > --- a/include/exec/memattrs.h
> > +++ b/include/exec/memattrs.h
> > @@ -48,6 +48,8 @@ typedef struct MemTxAttrs {
> >       unsigned int debug:1;
> >       /* Requester ID (for MSI for example) */
> >       unsigned int requester_id:16;
> > +    /* Access by CPU (as opposed to device DMA) */
> > +    unsigned int is_cpu:1;
> >       /*
> >        * PID (PCI PASID) support: Limited to 8 bits process identifier.
> > @@ -78,6 +80,7 @@ QEMU_BUILD_BUG_ON(sizeof(MemTxAttrs) > 8);
> >    * from "didn't specify" if necessary).
> >    */
> >   #define MEMTXATTRS_UNSPECIFIED ((MemTxAttrs) { .unspecified = true })
> > +#define MEMTXATTRS_CPU ((MemTxAttrs) { .is_cpu = 1, .unspecified = true })
> 
> I'm confused because now the MemTxAttrs IS specified...

Rest of flags are unspecified) I understand the confusion though, maybe
"unspecified" field should be renamed.

> I guess
> I rather MEMTXATTRS_UNSPECIFIED for unexplicit MemTxAttrs, all
> the rest shouldn't need a initializer macro.

Well consider:

            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,

Would be quite long and ugly without an initializer, would it not?


> 
> >   /* New-style MMIO accessors can indicate that the transaction failed.
> >    * A zero (MEMTX_OK) response means success; anything else is a failure
> > diff --git a/include/system/dma.h b/include/system/dma.h
> > index 82e7ad54374..c1e5652716a 100644
> > --- a/include/system/dma.h
> > +++ b/include/system/dma.h
> > @@ -84,6 +84,7 @@ static inline MemTxResult dma_memory_rw_relaxed(AddressSpace *as,
> >                                                   DMADirection dir,
> >                                                   MemTxAttrs attrs)
> >   {
> > +    attrs.is_cpu = 0;
> 
> OK. Even, GUEST_ERROR if attrs.is_cpu set then clear? Or assert clear.

surely not assert, guests can trigger this easily. GUEST_ERROR makes sense.

> >       return address_space_rw(as, addr, attrs,
> >                               buf, len, dir == DMA_DIRECTION_FROM_DEVICE);
> >   }
> > diff --git a/target/i386/cpu.h b/target/i386/cpu.h
> > index 3945e90371b..a23d9559325 100644
> > --- a/target/i386/cpu.h
> > +++ b/target/i386/cpu.h
> > @@ -2898,7 +2898,8 @@ static inline uint32_t cpu_compute_eflags(CPUX86State *env)
> >   static inline MemTxAttrs cpu_get_mem_attrs(CPUX86State *env)
> >   {
> > -    return ((MemTxAttrs) { .secure = (env->hflags & HF_SMM_MASK) != 0 });
> > +    return ((MemTxAttrs) { .secure = (env->hflags & HF_SMM_MASK) != 0,
> > +                           .is_cpu = 1 });
> >   }
> 
> 
> > diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
> > index d79eae58df8..ecd31a52982 100644
> > --- a/accel/tcg/cputlb.c
> > +++ b/accel/tcg/cputlb.c
> > @@ -1149,6 +1149,7 @@ void tlb_set_page_with_attrs(CPUState *cpu, vaddr addr,
> >                                hwaddr paddr, MemTxAttrs attrs, int prot,
> >                                int mmu_idx, vaddr size)
> >   {
> > +    attrs.is_cpu = 1;
> >       CPUTLBEntryFull full = {
> >           .phys_addr = paddr,
> >           .attrs = attrs,
> 
> I'm not yet convinced about TCG. It isn't in the security boundary.

But it's a cpu access so we kinda have to set it or it
can't access ECAM. Also you know. Not at the boundary and
intentionally leaving easy to fix holes around is not the same.

> > diff --git a/gdbstub/system.c b/gdbstub/system.c
> > index 8a1cdb11db3..29bfa775470 100644
> > --- a/gdbstub/system.c
> > +++ b/gdbstub/system.c
> > @@ -459,8 +459,9 @@ int gdb_target_memory_rw_debug(CPUState *cpu, hwaddr addr,
> >                                  uint8_t *buf, int len, bool is_write)
> >   {
> >       if (phy_memory_mode) {
> > +        MemTxAttrs attrs = { .debug = 1 };
> 
> OK but distinct preliminary patch.
> 
> >           MemTxResult res = address_space_rw(&address_space_memory, addr,
> > -                                           MEMTXATTRS_UNSPECIFIED, buf, len,
> > +                                           attrs, buf, len,
> >                                              is_write);
> >           return res == MEMTX_OK ? 0 : -1;
> >       }
> > diff --git a/hw/pci/pcie_host.c b/hw/pci/pcie_host.c
> > index 3717e1a0861..29d911c9241 100644
> > --- a/hw/pci/pcie_host.c
> > +++ b/hw/pci/pcie_host.c
> > @@ -22,6 +22,7 @@
> >   #include "qemu/osdep.h"
> >   #include "hw/pci/pci_device.h"
> >   #include "hw/pci/pcie_host.h"
> > +#include "qemu/log.h"
> >   #include "qemu/module.h"
> >   /* a helper function to get a PCIDevice for a given mmconfig address */
> > @@ -67,10 +68,26 @@ static uint64_t pcie_mmcfg_data_read(void *opaque,
> >       return pci_host_config_read_common(pci_dev, addr, limit, len);
> >   }
> > +static bool pcie_mmcfg_accepts(void *opaque, hwaddr addr,
> > +                                     unsigned size, bool is_write,
> > +                                     MemTxAttrs attrs)
> > +{
> > +    bool ok = attrs.is_cpu || attrs.debug;
> > +
> > +    if (!ok) {
> > +        qemu_log_mask(LOG_GUEST_ERROR,
> > +                      "pcie_mmcfg: DMA access to ECAM "
> > +                      "(offset 0x%"HWADDR_PRIx", size %u, is_write %d) rejected\n",
> > +                      addr, size, is_write);
> > +    }
> > +    return ok;
> > +}
> > +
> >   static const MemoryRegionOps pcie_mmcfg_ops = {
> >       .read = pcie_mmcfg_data_read,
> >       .write = pcie_mmcfg_data_write,
> >       .endianness = DEVICE_LITTLE_ENDIAN,
> > +    .valid.accepts = pcie_mmcfg_accepts,
> 
> This is the "pcie: block DMA access to ECAM" $subject, but this
> patch allows more.

In that it patches a bunch of places to pass is_cpu?
Sure. I didn't want to spend time splitting because
peter said he has a much simpler idea. So this is
just for comparison until we have that to compare to.


> >   };
> >   static void pcie_host_init(Object *obj)
> > diff --git a/system/qtest.c b/system/qtest.c
> > index 5ff3f9f27d8..e3b203717b3 100644
> > --- a/system/qtest.c
> > +++ b/system/qtest.c
> > @@ -537,22 +537,22 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
> >           if (words[0][5] == 'b') {
> >               uint8_t data = value;
> > -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                   &data, 1);
> >           } else if (words[0][5] == 'w') {
> >               uint16_t data = value;
> >               tswap16s(&data);
> > -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                   &data, 2);
> >           } else if (words[0][5] == 'l') {
> >               uint32_t data = value;
> >               tswap32s(&data);
> > -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                   &data, 4);
> >           } else if (words[0][5] == 'q') {
> >               uint64_t data = value;
> >               tswap64s(&data);
> > -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                   &data, 8);
> >           }
> >           qtest_send(chr, "OK\n");
> > @@ -570,21 +570,21 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
> >           if (words[0][4] == 'b') {
> >               uint8_t data;
> > -            address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                  &data, 1);
> >               value = data;
> >           } else if (words[0][4] == 'w') {
> >               uint16_t data;
> > -            address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                  &data, 2);
> >               value = tswap16(data);
> >           } else if (words[0][4] == 'l') {
> >               uint32_t data;
> > -            address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                  &data, 4);
> >               value = tswap32(data);
> >           } else if (words[0][4] == 'q') {
> > -            address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                  &value, 8);
> >               tswap64s(&value);
> >           }
> > @@ -604,7 +604,7 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
> >           g_assert(len);
> >           data = g_malloc(len);
> > -        address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED, data,
> > +        address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU, data,
> >                              len);
> >           enc = qemu_hexdump_line(NULL, data, len, 0, 0);
> > @@ -625,7 +625,7 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
> >           g_assert(ret == 0);
> >           data = g_malloc(len);
> > -        address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED, data,
> > +        address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU, data,
> >                              len);
> >           b64_data = g_base64_encode(data, len);
> >           qtest_sendf(chr, "OK %s\n", b64_data);
> > @@ -659,7 +659,7 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
> >                   data[i] = 0;
> >               }
> >           }
> > -        address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED, data,
> > +        address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU, data,
> >                               len);
> >           g_free(data);
> > @@ -681,7 +681,7 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
> >           if (len) {
> >               data = g_malloc(len);
> >               memset(data, pattern, len);
> > -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                   data, len);
> >               g_free(data);
> >           }
> > @@ -714,7 +714,7 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
> >               out_len = MIN(out_len, len);
> >           }
> > -        address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED, data,
> > +        address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU, data,
> >                               out_len);
> >           qtest_send(chr, "OK\n");
> 
> Restricting QTest doesn't seem right, it was never documented
> as "do the access on behalf of a vCPU", in particular we use
> that to test DMA path to devices with the 'null machine'.


At the moment "is_cpu" relaxes a restriction and does not add
any restrictions.


> 
> Overall I feel we are rushing on design change.
> 
> Is that CVE-2026-144214 critical? The GitLab issues are restricted.
> If so we might decide to delay the release by few weeks and
> actively work on a design.
> 
> Regards,
> 
> Phil.

Peter has access so he can make this decision.

-- 
MST

