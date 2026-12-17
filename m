Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA62606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hK4Qfppv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKYU-0007rN-6X; Thu, 17 Dec 2026 18:06:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xeKYO-0007kH-HV
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:06:30 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <anisa.su887@gmail.com>)
 id 1xeKYM-0002as-8v
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:06:28 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-3869f03af6aso75588eec.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 15:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797548784; x=1798153584; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FAUJTHSW6zYgDTtw6Y0j9e4YUs46WsSKdYZTrf3Gv/w=;
 b=hK4Qfppvbzs7L3aQbYj0QuJgfiIg2dQiOunK6d6c899CiDzNaJqvfZ1RoWAT5xp452
 SrQ9gpbqXGVn3ur8Gz+aj6NRZXInRaYd2m24bW8GZF4CDVYMPwiEoZBqEByn6j30Kc/A
 Mvd7MAePrw6PrBoosvt5AkZtIq5fsw23uRNa61OCLM6sTez/+7MVll92QJR2mUkEFp0X
 izMCiotubNqWw0GQDHJv0fk03pm3xC0NEEFr73Wkmj1Bzzo8VVnH4LBvQFzg9QJVdSqq
 JCigx8klvsHhGDNkU6KkzgEmi7k5QpxOWja1fVmfiXExu63nQK+a53vrRI0rCO59zj9F
 M2ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797548784; x=1798153584;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FAUJTHSW6zYgDTtw6Y0j9e4YUs46WsSKdYZTrf3Gv/w=;
 b=cLeNWvXYYAPfOLjcgLLgd804rnPBRmtuEnuRr/O9cdjJFb16ohuahVe6nLfRP1zrlF
 yQ24+AWqPwd1nFgbxclOQb2ElTVUP9OGyphsjcKKoPSYplODq91b/deSp9Mu5sCldus4
 Tu7Cq1yugO0F4R5Rw7oFVefR7BvV5zr0KNLCO+97znYBLRXngTb++UIS4uBq3SM/tdi/
 IEBeAL8/Ktmx8IIaRbiT3tQXW4byUUBzz+7LgL6L/x8VDsd/mTG5ubdOTj8TNyJRgjc7
 +rhATdNsUNMn+nVA1y+s0oDvoPvP5mRaOO8orhlaZaddYhsGQfhp1i4o90uNMC83ozwK
 6vZg==
X-Forwarded-Encrypted: i=1;
 AL+hErFSEfH3V6msoEqw78LCnMhD61OPLXCCBAwkYQyPiyDVSBpB54KgB0IJMJHj2Qk/uZcDsUC4QO/Xm3KF@nongnu.org
X-Gm-Message-State: AB4q+uHMx7D8toSEDRzaHoHXJO82azt/Rnw5rzzFlFWmbOxF50qV7VAO
 l5UjS0dYXMx3sHvalUu7KpU46GYWQJskNVkK4uuD1mUwFNeuLgYp0Jqr
X-Gm-Gg: AZFdTZfcE9YggC9XAEu3KU31kLObHTKqdXGexUpK/3R8e9dNHAYDfs953cRWCvmQ7Zt
 e1ifXy18xglp4wGv3h+d7Nvkq4ZUVGP0cokIZJZ3p8zKxfrgJBO4rh5kR34KhJH1K31P0jJBikn
 HPJlgchl5Bg8CST27tCKX8xOe8BOMTXZ40XnXi5IpbyG7GfkhmPutY64bdrNZWpQEwqf8NkPR+6
 +NdB4Ok1OPkS7HPwd5r5iVMGLfQZ7azoCIMJ97nLu/hO1YjWnlYlUb6Z3RDquEtdKjvevny6T5h
 QVZCpKIoQE+tZXCmAJMLLeGZwiMSpwrYY8mhzxzzmioB9DjBOYv91PtzNUdQZ+nv4gh+PyMjHro
 sVgshvmxWMMvTY3/hHqjrPcW1qvby5bh7DbjXf1kz4d/VrNfkKK1xLxnXI3SJG2iuFkrrPGrnhl
 32OVTWzgpLVrvMNqupOhhWTLP2XnzwvZrnahbibV6nHt6vL0xWu2jGOWJq46xilzUl1vH9YwL9k
 xUTnYGVA2/zWrvZSNaoJ9p1oClpPFHbSeH+KNWoBGCzllzBwYnuHZL6L7vtqYT3tB3zeAqTggZR
 fAuo3GYiA6XEKmwr+aiG341mZI8QAf+OAYGB6Zr3TjM75JbLghO/9CMpqXRp1HOgej1a8mJkOND
 Gp23lPj8gip7ZYOpWFhWHxfzXTA==
X-Received: by 2002:a05:7300:ca7:b0:36a:2f6c:490e with SMTP id
 5a478bee46e88-38a658d8b38mr7251563eec.6.1797548784316; 
 Thu, 17 Dec 2026 15:06:24 -0800 (PST)
Received: from cxlqual ([220.120.90.131]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a619ea61esm16773896eec.2.2026.12.17.15.06.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 15:06:23 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 18 Dec 2026 08:09:28 +0900
To: Anisa Su <anisa.su887@gmail.com>
Cc: Mirae Lim <lovemirae94@gmail.com>, qemu-devel@nongnu.org,
 jic23@kernel.org, linux-cxl@vger.kernel.org, junjie.cao@linux.dev
Subject: Re: [PATCH] hw/cxl: reset the CXL Device DVSEC on Conventional Reset
Message-ID: <ayRrqEt4mRTuJzoN@cxlqual>
References: <20261201115128.597068-1-lovemirae94@gmail.com>
 <ayRqwlgNaIpQZ-dX@cxlqual>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayRqwlgNaIpQZ-dX@cxlqual>
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=anisa.su887@gmail.com; helo=mail-dy1-x132d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 08:05:38AM +0900, Anisa Su wrote:
> On Tue, Dec 01, 2026 at 08:51:28PM +0900, Mirae Lim wrote:
> > The guest-writable fields of the CXL Device DVSEC (CXL r3.1 Section
> > 8.1.3) keep the values written by the previous guest across a system
> > reset or Secondary Bus Reset.
> > 
> > Linux writes only Mem_Enable in the DVSEC Control register.  On the
> > first boot Mem_Enable is 0, so Linux enables HDM decoding and sets
> > Mem_Enable to 1.  After a reboot Mem_Enable is still 1, so Linux takes
> > the device to be already configured through the DVSEC Range registers
> > and checks that those ranges fall inside a CFMWS.  Range Base is 0,
> > which is outside every CFMWS, and the endpoint fails to probe:
> > 
> >   cxl_pci 0000:0d:00.0: Range register decodes outside platform defined CXL ranges.
> >   cxl_mem mem0: endpoint2 failed probe
> > 
> > Restore Control to its initial value in ct3d_reset_hold(), which
> > clears Mem_Enable.  Control2, Lock and the Range 1/2 Base registers
> > are also guest-writable (cxl_component_create_dvsec() gives them a
> > write mask), so reset them to 0 along with it.  The DVSEC location
> > comes from the range recorded when the DVSEC was created
> > (cxl_cstate.dvsecs[PCIE_CXL_DEVICE_DVSEC]) and the field offsets from
> > CXLDVSECDevice, so nothing depends on the current config space layout.
> > Only these fields are written; the DVSEC header and the capability
> > chain are left intact.  Rebuilding the DVSEC instead, as Li Zhijian's
> > 2024 patch for this problem did, rewrites the extended capability next
> > pointer and drops the CDAT DOE capability that follows it.
> > 
> > The initial Control value is shared with build_dvsecs() through
> > CXL_DEVICE_DVSEC_CTRL_RESET.
> > 
> > Lock is RWO (CXL r3.1 Table 8-1) and is cleared upon a Conventional
> > Reset (Section 8.1.3.6), so the reset runs after the RESET_TYPE_WAKEUP
> > early return.
> > 
> > Fixes: e1706ea83da0 ("hw/cxl/device: Add a memory device (8.2.8.5)")
> > Signed-off-by: Mirae Lim <lovemirae94@gmail.com>
> Hi Mirae,
> 
> This patch looks good to me. I was able to reproduce the failure and
> confirm this patch fixes it with this patch applied on current master
> (e2374801a) and kernel = v7.4-rc7 with topo=single cxl-type3 under
> pxb-cxl/cxl-rp and tracing enabled for pci_cfg_write via:
> 	-trace enable=pci_cfg_write,file=$OUT/trace.log
> 
> Without the patch, the kernel sets the control register to 0x6 only on
> the first boot, which seen in trace.log. The following appears once in the file,
> across multiple reboots:
> 
> pci_cfg_write cxl-type3 0d:00.0 @0x10c <- 0x6
> 
> Where 0x100 is the start of CXL Device DVSEC, so with the control
> register offset of 0Ch, the control register is at 0x10c.
> 
> With the patch applied, the endpoint2 probe succeeds on reboot because the
> kernel sees the Mem_Enable is clear and sets it, so the
> trace file has "pci_cfg_write cxl-type3 0d:00.0 @0x10c <- 0x6" multiple
> times.
> 
> Tested-by: Anisa Su <anisa.su@samsung.com>
> Reviewed-by: Anisa Su <anisa.su@samsung.com>
> 
Oh one thing I forgot: I think it's preferred to use the latest released
spec for the references (r4.0). I think the section and table numbers
haven't changed, so you should just be able to find/replace r3.1 with
r4.0

- Anisa
> > ---
> > 
> > Notes:
> >     Earlier attempt by Li Zhijian (2024).  v2 was dropped from the CXL tree
> >     because it broke the CDAT DOE:
> >       v1: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1034316.html
> >       v2: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1035281.html
> >       dropped from tree: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1059233.html
> >     
> >     Testing:
> >     - Reproduced the endpoint2 probe failure on v11.2.0-rc2 without this
> >       patch.
> >     - With this patch, 3 guest reboots and a system_reset all pass.
> >     - Checked the five reset fields directly with setpci.
> >     - Also checked with sn= set, where the CXL Device DVSEC is at 0x10c.
> >     - Setting Secondary Bus Reset in the root port's Bridge Control
> >       register restores the five fields as well.
> >     - cxl-test passes.
> >     
> >     Not covered:
> >     - Root port, USP and DSP DVSECs are not handled.
> >     - RWL behaviour (fields becoming read-only once Lock is set) is not
> >       implemented.
> > 
> >  hw/mem/cxl_type3.c | 30 +++++++++++++++++++++++++++++-
> >  1 file changed, 29 insertions(+), 1 deletion(-)
> > 
> > diff --git a/hw/mem/cxl_type3.c b/hw/mem/cxl_type3.c
> > index 1ff01121f8..82a7a72d6e 100644
> > --- a/hw/mem/cxl_type3.c
> > +++ b/hw/mem/cxl_type3.c
> > @@ -334,6 +334,13 @@ static void ct3d_config_write(PCIDevice *pci_dev, uint32_t addr, uint32_t val,
> >   */
> >  #define UI64_NULL ~(0ULL)
> >  
> > +/*
> > + * Initial value of the CXL Device DVSEC Control register (CXL r3.1 Section
> > + * 8.1.3.2), used both when the DVSEC is built and when it is reset.
> > + * Only IO_Enable is set.
> > + */
> > +#define CXL_DEVICE_DVSEC_CTRL_RESET 0x2
> > +
> >  static void build_dvsecs(CXLType3Dev *ct3d)
> >  {
> >      CXLComponentState *cxl_cstate = &ct3d->cxl_cstate;
> > @@ -371,7 +378,7 @@ static void build_dvsecs(CXLType3Dev *ct3d)
> >  
> >      dvsec = (uint8_t *)&(CXLDVSECDevice){
> >          .cap = 0x1e,
> > -        .ctrl = 0x2,
> > +        .ctrl = CXL_DEVICE_DVSEC_CTRL_RESET,
> >          .status2 = 0x2,
> >          .range1_size_hi = range1_size_hi,
> >          .range1_size_lo = range1_size_lo,
> > @@ -1343,6 +1350,7 @@ static void ct3d_reset_hold(Object *obj, ResetType type)
> >      CXLType3Class *cvc = CXL_TYPE3_GET_CLASS(obj);
> >      uint32_t *reg_state = ct3d->cxl_cstate.crb.cache_mem_registers;
> >      uint32_t *write_msk = ct3d->cxl_cstate.crb.cache_mem_regs_write_mask;
> > +    uint8_t *dvsec;
> >  
> >      if (cvc->parent_phases.hold) {
> >          cvc->parent_phases.hold(obj, type);
> > @@ -1382,6 +1390,26 @@ static void ct3d_reset_hold(Object *obj, ResetType type)
> >          return;
> >      }
> >  
> > +    /*
> > +     * Restore the guest-writable fields of the CXL Device DVSEC (CXL r3.1
> > +     * Section 8.1.3) to their initial values, so that a guest booting after
> > +     * the reset does not find the Control, Lock and Range Base values left
> > +     * by the previous one.  Lock is RWO and must only be cleared by a
> > +     * Conventional Reset, hence this placement after the wakeup check.
> > +     * The header, Capability, Status and Range Size fields are read-only
> > +     * or device-defined and are left as they are.
> > +     */
> > +    dvsec = PCI_DEVICE(obj)->config +
> > +            range_lob(&ct3d->cxl_cstate.dvsecs[PCIE_CXL_DEVICE_DVSEC]);
> > +    pci_set_word(dvsec + offsetof(CXLDVSECDevice, ctrl),
> > +                 CXL_DEVICE_DVSEC_CTRL_RESET);
> > +    pci_set_word(dvsec + offsetof(CXLDVSECDevice, ctrl2), 0);
> > +    pci_set_word(dvsec + offsetof(CXLDVSECDevice, lock), 0);
> > +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range1_base_hi), 0);
> > +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range1_base_lo), 0);
> > +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range2_base_hi), 0);
> > +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range2_base_lo), 0);
> > +
> >      cxl_discard_all_event_records(&ct3d->cxl_dstate);
> >      for (int i = 0; i < CXL_EVENT_TYPE_MAX; i++) {
> >          ct3d->cxl_dstate.event_logs[i].irq_enabled = false;
> > 
> > base-commit: fae886567b48c672977acde6b775dd7e2d2121c1
> > -- 
> > 2.34.1
> > 

