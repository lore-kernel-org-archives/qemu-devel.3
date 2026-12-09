Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969DD606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 21:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yjv1TjY5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CVWjVdx3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbOoH-0001lD-9B; Wed, 09 Dec 2026 16:02:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xbOnt-0001Vs-Mq
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 16:02:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xbOnp-0004AR-VM
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 16:02:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796850137;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=KdarVV1oCgfPtmqyUQn4Z/xXnE04Q0b4hzexHNeOFGY=;
 b=Yjv1TjY5CWV45u1cMRj9Q+ntBXjBjx8sTsNC0km2JSTrpMVUg7UrL0mZIuSa9CMl4mE/ae
 AnZNYq9XVmdndNCepK9vbt57tyS3sJn8PARQe+0FSC8FVsBsXncqd/ql3on+kyPOPpLaXF
 VDCxtzEA+vQLes8DzpGn/BmiRctlh74=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-687-Ey-jW8BNOv2Sp5GnQvYhtg-1; Wed, 9 Dec 2026 21:02:13 +0000
X-MC-Unique: Ey-jW8BNOv2Sp5GnQvYhtg-1
X-Mimecast-MFC-AGG-ID: Ey-jW8BNOv2Sp5GnQvYhtg_1796850132
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4a35db2d6b3so11465675e9.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 13:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796850132; x=1797454932; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KdarVV1oCgfPtmqyUQn4Z/xXnE04Q0b4hzexHNeOFGY=;
 b=CVWjVdx3qgnP+ypoJhpxr/alwzt46gm9zhMK+qwtY9QsuWAMKXB0IkoK5YwRqenmMJ
 USKmCQaLnvUF5ULhKRZ937kvvV0gG56UEk+RWX6l0xGMA+NtEkgVJfddDPpyfi0EKVeU
 TSxPQLP33Lva95swFXRcc+JLa7Vv/I8wWijixjA9GPRgOTh6TWiePC5i6qX36mYc/LwL
 MSZ4U/oTTPWv7Tx3gCpY88WF1maG7rzcB+1a+VepbrbC2b/E9vHa67AFq6BAazAqP5qv
 QRnva28Oxew6Pgqvke3OQIFVCJQrAgBz5V1k6WqEOQDS7p2cHGleHyxrxcJIuJhlE4Q5
 HhYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796850132; x=1797454932;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=KdarVV1oCgfPtmqyUQn4Z/xXnE04Q0b4hzexHNeOFGY=;
 b=lNxZ72CX7q7CWuIZ8kDEgCQbx0Xih6smRC1MkzhNQ/Zl31Biuo/PpLLdLCCo8skPr8
 /zjBAN6AQ309kKRnj/89z2GFVzgNxMmNOpG5bi9pMQvD0X7FInoYk7iEdbLtJTAKP7hW
 y4J3d1H3gZBHXXJfmUK4Dsd/KZqLvgPWVPcKSzKX2GcPjG495YNQ8UIQITKCw8ISHapx
 LVY+4At4rmZ93kL5UkzN3v6zIey1Pq8+y25NP6U7h6sbAjV1xP+yGAEwotHkwE0tgTkr
 sxWKMTRwFZuenQ6xrlpdiV4eZwwHiTFcoZm1WsBHIP4mlTXNQsLBpPEsAiMNmYduTgrR
 r1BQ==
X-Gm-Message-State: APuU4Z/w8fmzORWXnxTW3+cSWJa3FLouRLmhRHgk9NVEgJf/uHrPWSyv
 w2IDZrmlsH7d93UtMcGkMXo7Y9tBpwkdkTBajHNQOL0fMzMwV3ZDZoNC8VdfBEdF+SHaGjTYfKz
 q+BXnBahM92cE1Ls7VeqbRgsgtsMSxwqxO0m6/+mPzC4tyz+GiH3jJJTb
X-Gm-Gg: AZFdTZe7Ngjqv2nWGPjGqM4Guykj9bpnMN6tc/TEHZVYXMyRpRDP10UqG1b+mnKC+YB
 GUjDLCmElSbssMqM1ZeYrzdpdnDII/LxwwnxFSzGKKP5BRGMR9LWb6PsLOVYFuoObXgrUX/P6I/
 xSeb8p7LfE1z7KDndI6VHZyC7P5L7+4SU1PqE8olYkzHRaxQPXziqHksqwYwwLcu1wsnzLFoe6w
 wjUiYWCRkvSTUVRmsbK945jsFn9t+zhpA4i/GZ9rqN3HjfXyQGjxX8oTiiDDhgD4fv8w4hCPQMV
 /h8Q3+XO0jouh7FinnqYXsSn5KhNOiR3urH3J2KGADEBdhk/QeizBshxLQRSr9kFXtzMS0KGXRK
 8BUAZrO8tUwDQNcB+fBkHTeJdT2gLJ12+ZfStcT72
X-Received: by 2002:a05:600c:3b1a:b0:4a2:1a:a120 with SMTP id
 5b1f17b1804b1-4bc0ed05378mr74195995e9.6.1796850132030; 
 Wed, 09 Dec 2026 13:02:12 -0800 (PST)
X-Received: by 2002:a05:600c:3b1a:b0:4a2:1a:a120 with SMTP id
 5b1f17b1804b1-4bc0ed05378mr74195495e9.6.1796850131241; 
 Wed, 09 Dec 2026 13:02:11 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc19de621dsm13218035e9.2.2026.12.09.13.02.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 13:02:10 -0800 (PST)
Date: Wed, 9 Dec 2026 16:02:04 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mohamed Mediouni <mohamed@unpredictable.fr>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Alexander Graf <agraf@csgraf.de>, Peter Maydell <peter.maydell@linaro.org>,
 Pedro Barbuda <pbarbuda@microsoft.com>, Zhao Liu <zhao1.liu@intel.com>,
 Roman Bolshakov <rbolshakov@ddn.com>,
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
Message-ID: <20261209160100-mutt-send-email-mst@kernel.org>
References: <1e5513374ad5a11502dec507f626a24325ec23ae.1796772056.git.mst@redhat.com>
 <BDFE2D43-E12A-45BC-9A78-7802475B957C@unpredictable.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <BDFE2D43-E12A-45BC-9A78-7802475B957C@unpredictable.fr>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 12:15:29PM +0100, Mohamed Mediouni wrote:
> 
> 
> > On 9. Dec 2026, at 00:23, Michael S. Tsirkin <mst@redhat.com> wrote:
> > 
> > PCIe devices normally should not be able to target the ECAM with DMA:
> > the PCI express spec says things like (emphasis mine):
> >    For those systems that implement the ECAM, the PCI Express Host
> >    Bridge is required to translate the memory-mapped PCI Express
> >    Configuration Space *accesses from the host processor* to PCI Express
> >    configuration transactions.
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
> 
> For WHP/HVF:
> 
> Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> 
> This makes me a bit curious though on whether actual hardware allows
> this or not, might depend on the platform.

The pcie spec does not ask them to, so that would be extra hardware
for no clear benefit. But, hardware can we weird.

> Tbh I don’t see this one
> as a security bug.
> 
> > ---
> > 
> > Changes from v1:
> > is_dma->is_cpu + set it on all cpu paths
> > 
> > The patch is much more intrusive now.
> > Let's see what Peter comes up with, before we
> > decide.
> > 
> > include/exec/memattrs.h       |  3 +++
> > include/system/dma.h          |  1 +
> > target/i386/cpu.h             |  3 ++-
> > accel/kvm/kvm-all.c           |  5 ++++-
> > accel/tcg/cputlb.c            |  1 +
> > gdbstub/system.c              |  3 ++-
> > hw/pci/pcie_host.c            | 17 +++++++++++++++++
> > system/qtest.c                | 26 +++++++++++++-------------
> > target/arm/hvf/hvf.c          |  4 ++--
> > target/arm/whpx/whpx-all.c    |  4 ++--
> > target/i386/hvf/hvf.c         |  2 +-
> > target/i386/nvmm/nvmm-all.c   |  4 ++--
> > target/i386/whpx/whpx-all.c   |  2 +-
> > target/microblaze/op_helper.c |  4 ++--
> > target/riscv/kvm/kvm-cpu.c    |  2 +-
> > target/s390x/diag.c           |  4 ++--
> > target/sparc/ldst_helper.c    | 20 ++++++++++----------
> > 17 files changed, 66 insertions(+), 39 deletions(-)
> > 
> > diff --git a/include/exec/memattrs.h b/include/exec/memattrs.h
> > index 52ee9552491..b0d22e6b185 100644
> > --- a/include/exec/memattrs.h
> > +++ b/include/exec/memattrs.h
> > @@ -48,6 +48,8 @@ typedef struct MemTxAttrs {
> >     unsigned int debug:1;
> >     /* Requester ID (for MSI for example) */
> >     unsigned int requester_id:16;
> > +    /* Access by CPU (as opposed to device DMA) */
> > +    unsigned int is_cpu:1;
> > 
> >     /*
> >      * PID (PCI PASID) support: Limited to 8 bits process identifier.
> > @@ -78,6 +80,7 @@ QEMU_BUILD_BUG_ON(sizeof(MemTxAttrs) > 8);
> >  * from "didn't specify" if necessary).
> >  */
> > #define MEMTXATTRS_UNSPECIFIED ((MemTxAttrs) { .unspecified = true })
> > +#define MEMTXATTRS_CPU ((MemTxAttrs) { .is_cpu = 1, .unspecified = true })
> > 
> > /* New-style MMIO accessors can indicate that the transaction failed.
> >  * A zero (MEMTX_OK) response means success; anything else is a failure
> > diff --git a/include/system/dma.h b/include/system/dma.h
> > index 82e7ad54374..c1e5652716a 100644
> > --- a/include/system/dma.h
> > +++ b/include/system/dma.h
> > @@ -84,6 +84,7 @@ static inline MemTxResult dma_memory_rw_relaxed(AddressSpace *as,
> >                                                 DMADirection dir,
> >                                                 MemTxAttrs attrs)
> > {
> > +    attrs.is_cpu = 0;
> >     return address_space_rw(as, addr, attrs,
> >                             buf, len, dir == DMA_DIRECTION_FROM_DEVICE);
> > }
> > diff --git a/target/i386/cpu.h b/target/i386/cpu.h
> > index 3945e90371b..a23d9559325 100644
> > --- a/target/i386/cpu.h
> > +++ b/target/i386/cpu.h
> > @@ -2898,7 +2898,8 @@ static inline uint32_t cpu_compute_eflags(CPUX86State *env)
> > 
> > static inline MemTxAttrs cpu_get_mem_attrs(CPUX86State *env)
> > {
> > -    return ((MemTxAttrs) { .secure = (env->hflags & HF_SMM_MASK) != 0 });
> > +    return ((MemTxAttrs) { .secure = (env->hflags & HF_SMM_MASK) != 0,
> > +                           .is_cpu = 1 });
> > }
> > 
> > static inline int32_t x86_get_a20_mask(CPUX86State *env)
> > diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
> > index 411f28dde21..bdb65b4d837 100644
> > --- a/accel/kvm/kvm-all.c
> > +++ b/accel/kvm/kvm-all.c
> > @@ -3144,6 +3144,8 @@ static void kvm_handle_io(uint16_t port, MemTxAttrs attrs, void *data, int direc
> >     int i;
> >     uint8_t *ptr = data;
> > 
> > +    /* The vCPU is performing the access */
> > +    attrs.is_cpu = 1;
> >     for (i = 0; i < count; i++) {
> >         address_space_rw(&address_space_io, port, attrs,
> >                          ptr, size,
> > @@ -3543,7 +3545,8 @@ int kvm_cpu_exec(CPUState *cpu)
> >             ret = 0;
> >             break;
> >         case KVM_EXIT_MMIO:
> > -            /* Called outside BQL */
> > +            /* Called outside BQL. The vCPU is performing the access. */
> > +            attrs.is_cpu = 1;
> >             address_space_rw(&address_space_memory,
> >                              run->mmio.phys_addr, attrs,
> >                              run->mmio.data,
> > diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
> > index d79eae58df8..ecd31a52982 100644
> > --- a/accel/tcg/cputlb.c
> > +++ b/accel/tcg/cputlb.c
> > @@ -1149,6 +1149,7 @@ void tlb_set_page_with_attrs(CPUState *cpu, vaddr addr,
> >                              hwaddr paddr, MemTxAttrs attrs, int prot,
> >                              int mmu_idx, vaddr size)
> > {
> > +    attrs.is_cpu = 1;
> >     CPUTLBEntryFull full = {
> >         .phys_addr = paddr,
> >         .attrs = attrs,
> > diff --git a/gdbstub/system.c b/gdbstub/system.c
> > index 8a1cdb11db3..29bfa775470 100644
> > --- a/gdbstub/system.c
> > +++ b/gdbstub/system.c
> > @@ -459,8 +459,9 @@ int gdb_target_memory_rw_debug(CPUState *cpu, hwaddr addr,
> >                                uint8_t *buf, int len, bool is_write)
> > {
> >     if (phy_memory_mode) {
> > +        MemTxAttrs attrs = { .debug = 1 };
> >         MemTxResult res = address_space_rw(&address_space_memory, addr,
> > -                                           MEMTXATTRS_UNSPECIFIED, buf, len,
> > +                                           attrs, buf, len,
> >                                            is_write);
> >         return res == MEMTX_OK ? 0 : -1;
> >     }
> > diff --git a/hw/pci/pcie_host.c b/hw/pci/pcie_host.c
> > index 3717e1a0861..29d911c9241 100644
> > --- a/hw/pci/pcie_host.c
> > +++ b/hw/pci/pcie_host.c
> > @@ -22,6 +22,7 @@
> > #include "qemu/osdep.h"
> > #include "hw/pci/pci_device.h"
> > #include "hw/pci/pcie_host.h"
> > +#include "qemu/log.h"
> > #include "qemu/module.h"
> > 
> > /* a helper function to get a PCIDevice for a given mmconfig address */
> > @@ -67,10 +68,26 @@ static uint64_t pcie_mmcfg_data_read(void *opaque,
> >     return pci_host_config_read_common(pci_dev, addr, limit, len);
> > }
> > 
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
> > static const MemoryRegionOps pcie_mmcfg_ops = {
> >     .read = pcie_mmcfg_data_read,
> >     .write = pcie_mmcfg_data_write,
> >     .endianness = DEVICE_LITTLE_ENDIAN,
> > +    .valid.accepts = pcie_mmcfg_accepts,
> > };
> > 
> > static void pcie_host_init(Object *obj)
> > diff --git a/system/qtest.c b/system/qtest.c
> > index 5ff3f9f27d8..e3b203717b3 100644
> > --- a/system/qtest.c
> > +++ b/system/qtest.c
> > @@ -537,22 +537,22 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
> > 
> >         if (words[0][5] == 'b') {
> >             uint8_t data = value;
> > -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                 &data, 1);
> >         } else if (words[0][5] == 'w') {
> >             uint16_t data = value;
> >             tswap16s(&data);
> > -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                 &data, 2);
> >         } else if (words[0][5] == 'l') {
> >             uint32_t data = value;
> >             tswap32s(&data);
> > -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                 &data, 4);
> >         } else if (words[0][5] == 'q') {
> >             uint64_t data = value;
> >             tswap64s(&data);
> > -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                 &data, 8);
> >         }
> >         qtest_send(chr, "OK\n");
> > @@ -570,21 +570,21 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
> > 
> >         if (words[0][4] == 'b') {
> >             uint8_t data;
> > -            address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                &data, 1);
> >             value = data;
> >         } else if (words[0][4] == 'w') {
> >             uint16_t data;
> > -            address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                &data, 2);
> >             value = tswap16(data);
> >         } else if (words[0][4] == 'l') {
> >             uint32_t data;
> > -            address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                &data, 4);
> >             value = tswap32(data);
> >         } else if (words[0][4] == 'q') {
> > -            address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                &value, 8);
> >             tswap64s(&value);
> >         }
> > @@ -604,7 +604,7 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
> >         g_assert(len);
> > 
> >         data = g_malloc(len);
> > -        address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED, data,
> > +        address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU, data,
> >                            len);
> > 
> >         enc = qemu_hexdump_line(NULL, data, len, 0, 0);
> > @@ -625,7 +625,7 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
> >         g_assert(ret == 0);
> > 
> >         data = g_malloc(len);
> > -        address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED, data,
> > +        address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU, data,
> >                            len);
> >         b64_data = g_base64_encode(data, len);
> >         qtest_sendf(chr, "OK %s\n", b64_data);
> > @@ -659,7 +659,7 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
> >                 data[i] = 0;
> >             }
> >         }
> > -        address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED, data,
> > +        address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU, data,
> >                             len);
> >         g_free(data);
> > 
> > @@ -681,7 +681,7 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
> >         if (len) {
> >             data = g_malloc(len);
> >             memset(data, pattern, len);
> > -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> > +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
> >                                 data, len);
> >             g_free(data);
> >         }
> > @@ -714,7 +714,7 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
> >             out_len = MIN(out_len, len);
> >         }
> > 
> > -        address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED, data,
> > +        address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU, data,
> >                             out_len);
> > 
> >         qtest_send(chr, "OK\n");
> > diff --git a/target/arm/hvf/hvf.c b/target/arm/hvf/hvf.c
> > index 4334ff866d4..80d90f3f7e3 100644
> > --- a/target/arm/hvf/hvf.c
> > +++ b/target/arm/hvf/hvf.c
> > @@ -2464,9 +2464,9 @@ static int hvf_handle_exception(CPUState *cpu, hv_vcpu_exit_exception_t *excp)
> >          */
> >         if (iswrite) {
> >             val = hvf_get_reg(cpu, srt);
> > -            address_space_write(as, ipa, MEMTXATTRS_UNSPECIFIED, &val, len);
> > +            address_space_write(as, ipa, MEMTXATTRS_CPU, &val, len);
> >         } else {
> > -            address_space_read(as, ipa, MEMTXATTRS_UNSPECIFIED, &val, len);
> > +            address_space_read(as, ipa, MEMTXATTRS_CPU, &val, len);
> >             if (sse) {
> >                 val = sextract64(val, 0, len * 8);
> >             }
> > diff --git a/target/arm/whpx/whpx-all.c b/target/arm/whpx/whpx-all.c
> > index ded42c980ba..a5f3a123197 100644
> > --- a/target/arm/whpx/whpx-all.c
> > +++ b/target/arm/whpx/whpx-all.c
> > @@ -371,11 +371,11 @@ static int whpx_handle_mmio(CPUState *cpu, WHV_MEMORY_ACCESS_CONTEXT *ctx)
> >         val = whpx_get_gp_reg(cpu, srt);
> >         address_space_write(&address_space_memory,
> >                             ctx->Gpa,
> > -                            MEMTXATTRS_UNSPECIFIED, &val, len);
> > +                            MEMTXATTRS_CPU, &val, len);
> >     } else {
> >         address_space_read(&address_space_memory,
> >                            ctx->Gpa,
> > -                           MEMTXATTRS_UNSPECIFIED, &val, len);
> > +                           MEMTXATTRS_CPU, &val, len);
> >         if (sse) {
> >             val = sextract64(val, 0, len * 8);
> >         }
> > diff --git a/target/i386/hvf/hvf.c b/target/i386/hvf/hvf.c
> > index 150598418e2..ae8da3e841b 100644
> > --- a/target/i386/hvf/hvf.c
> > +++ b/target/i386/hvf/hvf.c
> > @@ -112,7 +112,7 @@ void hvf_handle_io(CPUState *env, uint16_t port, void *buffer,
> >     uint8_t *ptr = buffer;
> > 
> >     for (i = 0; i < count; i++) {
> > -        address_space_rw(&address_space_io, port, MEMTXATTRS_UNSPECIFIED,
> > +        address_space_rw(&address_space_io, port, MEMTXATTRS_CPU,
> >                          ptr, size,
> >                          direction);
> >         ptr += size;
> > diff --git a/target/i386/nvmm/nvmm-all.c b/target/i386/nvmm/nvmm-all.c
> > index 8a1af35ed32..b2c551d9322 100644
> > --- a/target/i386/nvmm/nvmm-all.c
> > +++ b/target/i386/nvmm/nvmm-all.c
> > @@ -500,7 +500,7 @@ nvmm_vcpu_post_run(CPUState *cpu, struct nvmm_vcpu_exit *exit)
> > static void
> > nvmm_io_callback(struct nvmm_io *io)
> > {
> > -    MemTxAttrs attrs = { 0 };
> > +    MemTxAttrs attrs = { .is_cpu = 1 };
> >     int ret;
> > 
> >     ret = address_space_rw(&address_space_io, io->port, attrs, io->data,
> > @@ -519,7 +519,7 @@ static void
> > nvmm_mem_callback(struct nvmm_mem *mem)
> > {
> >     /* TODO: Get CPUState via mem->vcpu? */
> > -    address_space_rw(&address_space_memory, mem->gpa, MEMTXATTRS_UNSPECIFIED,
> > +    address_space_rw(&address_space_memory, mem->gpa, MEMTXATTRS_CPU,
> >                      mem->data, mem->size, mem->write);
> > 
> >     /* Needed, otherwise infinite loop. */
> > diff --git a/target/i386/whpx/whpx-all.c b/target/i386/whpx/whpx-all.c
> > index df1c772eb30..70a14ab3719 100644
> > --- a/target/i386/whpx/whpx-all.c
> > +++ b/target/i386/whpx/whpx-all.c
> > @@ -1174,7 +1174,7 @@ static void handle_io(CPUState *env, uint16_t port, void *buffer,
> >     uint8_t *ptr = buffer;
> > 
> >     for (i = 0; i < count; i++) {
> > -        address_space_rw(&address_space_io, port, MEMTXATTRS_UNSPECIFIED,
> > +        address_space_rw(&address_space_io, port, MEMTXATTRS_CPU,
> >                          ptr, size,
> >                          direction);
> >         ptr += size;
> > diff --git a/target/microblaze/op_helper.c b/target/microblaze/op_helper.c
> > index eb244faa7ee..38455d74355 100644
> > --- a/target/microblaze/op_helper.c
> > +++ b/target/microblaze/op_helper.c
> > @@ -463,7 +463,7 @@ uint32_t HELPER(NAME)(CPUMBState *env, uint64_t ea)                     \
> > {                                                                       \
> >     CPUState *cs = env_cpu(env);                                        \
> >     MemTxResult txres;                                                  \
> > -    TYPE ret = FUNC(cs->as, ea, MEMTXATTRS_UNSPECIFIED, &txres);        \
> > +    TYPE ret = FUNC(cs->as, ea, MEMTXATTRS_CPU, &txres);        \
> >     if (unlikely(txres != MEMTX_OK)) {                                  \
> >         mb_transaction_failed_internal(cs, ea, ea, sizeof(TYPE),        \
> >                                        MMU_DATA_LOAD, GETPC());         \
> > @@ -482,7 +482,7 @@ void HELPER(NAME)(CPUMBState *env, uint32_t data, uint64_t ea)          \
> > {                                                                       \
> >     CPUState *cs = env_cpu(env);                                        \
> >     MemTxResult txres;                                                  \
> > -    FUNC(cs->as, ea, data, MEMTXATTRS_UNSPECIFIED, &txres);             \
> > +    FUNC(cs->as, ea, data, MEMTXATTRS_CPU, &txres);             \
> >     if (unlikely(txres != MEMTX_OK)) {                                  \
> >         mb_transaction_failed_internal(cs, ea, ea, sizeof(TYPE),        \
> >                                        MMU_DATA_STORE, GETPC());        \
> > diff --git a/target/riscv/kvm/kvm-cpu.c b/target/riscv/kvm/kvm-cpu.c
> > index 32f18a1589f..188d513e62b 100644
> > --- a/target/riscv/kvm/kvm-cpu.c
> > +++ b/target/riscv/kvm/kvm-cpu.c
> > @@ -1688,7 +1688,7 @@ bool kvm_arch_stop_on_emulation_error(CPUState *cs)
> > 
> > static void kvm_riscv_handle_sbi_dbcn(CPUState *cs, struct kvm_run *run)
> > {
> > -    const MemTxAttrs attrs = MEMTXATTRS_UNSPECIFIED;
> > +    const MemTxAttrs attrs = MEMTXATTRS_CPU;
> >     g_autofree uint8_t *buf = NULL;
> >     RISCVCPU *cpu = RISCV_CPU(cs);
> >     target_ulong num_bytes;
> > diff --git a/target/s390x/diag.c b/target/s390x/diag.c
> > index f465a2eed23..bccdadbe4a1 100644
> > --- a/target/s390x/diag.c
> > +++ b/target/s390x/diag.c
> > @@ -90,7 +90,7 @@ static void s390_ipl_read(CPUS390XState *env, uint64_t addr,
> >         s390_cpu_pv_mem_read(env_archcpu(env), 0, data, size);
> >     } else {
> >         address_space_read(cpu_get_address_space(env_cpu(env), 0), addr,
> > -                           MEMTXATTRS_UNSPECIFIED, data, size);
> > +                           MEMTXATTRS_CPU, data, size);
> >     }
> > }
> > 
> > @@ -101,7 +101,7 @@ static void s390_ipl_write(CPUS390XState *env, uint64_t addr,
> >         s390_cpu_pv_mem_write(env_archcpu(env), 0, data, size);
> >     } else {
> >         address_space_write(cpu_get_address_space(env_cpu(env), 0), addr,
> > -                            MEMTXATTRS_UNSPECIFIED, data, size);
> > +                            MEMTXATTRS_CPU, data, size);
> >     }
> > }
> > 
> > diff --git a/target/sparc/ldst_helper.c b/target/sparc/ldst_helper.c
> > index 74d9cc1c966..d3fe626254b 100644
> > --- a/target/sparc/ldst_helper.c
> > +++ b/target/sparc/ldst_helper.c
> > @@ -704,20 +704,20 @@ uint64_t HELPER(ld_asi)(CPUSPARCState *env, target_ulong addr,
> >         switch (size) {
> >         case 1:
> >             ret = address_space_ldub(cs->as, access_addr,
> > -                                     MEMTXATTRS_UNSPECIFIED, &result);
> > +                                     MEMTXATTRS_CPU, &result);
> >             break;
> >         case 2:
> >             ret = address_space_lduw_be(cs->as, access_addr,
> > -                                        MEMTXATTRS_UNSPECIFIED, &result);
> > +                                        MEMTXATTRS_CPU, &result);
> >             break;
> >         default:
> >         case 4:
> >             ret = address_space_ldl_be(cs->as, access_addr,
> > -                                       MEMTXATTRS_UNSPECIFIED, &result);
> > +                                       MEMTXATTRS_CPU, &result);
> >             break;
> >         case 8:
> >             ret = address_space_ldq_be(cs->as, access_addr,
> > -                                       MEMTXATTRS_UNSPECIFIED, &result);
> > +                                       MEMTXATTRS_CPU, &result);
> >             break;
> >         }
> > 
> > @@ -880,7 +880,7 @@ void HELPER(st_asi)(CPUSPARCState *env, target_ulong addr, uint64_t val,
> > 
> >                 env->mxccdata[i] = address_space_ldq_be(cs->as,
> >                                                         access_addr,
> > -                                                        MEMTXATTRS_UNSPECIFIED,
> > +                                                        MEMTXATTRS_CPU,
> >                                                         &result);
> >                 if (result != MEMTX_OK) {
> >                     /* TODO: investigate whether this is the right behaviour */
> > @@ -907,7 +907,7 @@ void HELPER(st_asi)(CPUSPARCState *env, target_ulong addr, uint64_t val,
> >                 hwaddr access_addr = (env->mxccregs[1] & 0xffffffffULL) + 8 * i;
> > 
> >                 address_space_stq_be(cs->as, access_addr, env->mxccdata[i],
> > -                                     MEMTXATTRS_UNSPECIFIED, &result);
> > +                                     MEMTXATTRS_CPU, &result);
> > 
> >                 if (result != MEMTX_OK) {
> >                     /* TODO: investigate whether this is the right behaviour */
> > @@ -1069,20 +1069,20 @@ void HELPER(st_asi)(CPUSPARCState *env, target_ulong addr, uint64_t val,
> >             switch (size) {
> >             case 1:
> >                 address_space_stb(cs->as, access_addr, val,
> > -                                  MEMTXATTRS_UNSPECIFIED, &result);
> > +                                  MEMTXATTRS_CPU, &result);
> >                 break;
> >             case 2:
> >                 address_space_stw_be(cs->as, access_addr, val,
> > -                                     MEMTXATTRS_UNSPECIFIED, &result);
> > +                                     MEMTXATTRS_CPU, &result);
> >                 break;
> >             case 4:
> >             default:
> >                 address_space_stl_be(cs->as, access_addr, val,
> > -                                     MEMTXATTRS_UNSPECIFIED, &result);
> > +                                     MEMTXATTRS_CPU, &result);
> >                 break;
> >             case 8:
> >                 address_space_stq_be(cs->as, access_addr, val,
> > -                                     MEMTXATTRS_UNSPECIFIED, &result);
> > +                                     MEMTXATTRS_CPU, &result);
> >                 break;
> >             }
> >             if (result != MEMTX_OK) {
> > -- 
> > MST
> > 

