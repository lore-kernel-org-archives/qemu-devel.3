Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055AB606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=brGO5Lk5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVcq-0008DW-KG; Fri, 18 Dec 2026 05:55:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lovemirae94@gmail.com>)
 id 1xeVcp-0008C8-Ex
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 05:55:47 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <lovemirae94@gmail.com>)
 id 1xeVcm-0005Rq-7k
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 05:55:47 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c50aaad19fbso213323566b.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 02:55:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797591342; cv=none;
 d=google.com; s=arc-20260327;
 b=dUceiNQbw77YMPc+1ntUN6gdAVztHBahHoSmCiCMITA8xI1vqcyVKw2NW56ZtLv4A2
 PDRdP6i1bBioLrYjQXGS6tkR918R1YL98+89mMnwxCYpl4QJ/ecGo+FZD34Fx4uoVc+E
 ZEuR5EYmfXrlIc0o/4B4c8soH09bfE4J3KfycF7+Tao6/Ncv4WaH5syGPH5XVK66I+o2
 A3+Lq9Hk7P+qZhsJJdCukYCNfoouKM4wiZytfUQU59F0uaacZ5531gJ/vgie6m7EfT4B
 nRDLxGzLM83GpULq2YnAn6rlMREKcfuFC4NRaddwr5lrQLCioaIc4i2Btce+mpx+6vrN
 wp4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=hMT1vFaM4TBVcztDm4F7wYwRBrAp/rVTz0tdZSIg2Bw=;
 fh=fOjuzUW9coxKJA3SK3JCVZEz5AFdaLFlHwxMnN8pWZk=;
 b=UZ8ATPTRQOvOfyYb701n1vO6XxvRUzPzIH0no6pO0Z4r0YKDezfQFmPxoCjp35Do01
 qRq7qYwpyCh2UYFWhuHT5kFHPaGt0csyP4Wbi/m29T1GZMouq7jv10J717XMw4pvkKXo
 JoKiBOjEzPRv7NO/9DuHfTIxZVX5yiQR1K9W8RP6VyA4bHlC89LEmUJZXuFLZFwTMeHy
 +NHkOxYtuA1bw9wS2c9gv27YWOtfW47Z80oM94ZXpU1zIGe91zlr5t95Lz+PPIttweXj
 PY2BNqydsaeFk5hVnVPXeTHIO7mT1aGp0mhZYgVtHV+Wr2e8VKYL79j4uvGJqp63otFu
 cCzg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797591342; x=1798196142; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hMT1vFaM4TBVcztDm4F7wYwRBrAp/rVTz0tdZSIg2Bw=;
 b=brGO5Lk5r4z0icUsH7emBMZ9RscMhmH6pp0qKtyaCMM3GLhI/ZMMaeHb4DPOSe1qw9
 +vxtSAgsydmvh9b0ZST+iEcB/d2Tgehp8mxtfh/SbmjIGntN7h7nD901EzTW1+ynUXxd
 06Wz/9Pp9T3I+b992VAjv5C83uz1zAtqpmMjwHJTgZDX/DAKcq+arq7WDXzYWIjerGdy
 +2UzGZusv8q3beROzBSxEDyuQKxsY9HZFC1TQ+s6n+rJ8gV10y48iOewItBuFOsspN4l
 +qRIb4G5VGY9wyt5CBfA7QrpOCBa0rLbbNwnR22g26YKuVhNu7pb9b4LNhgCR6bleMEb
 1w9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797591342; x=1798196142;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=hMT1vFaM4TBVcztDm4F7wYwRBrAp/rVTz0tdZSIg2Bw=;
 b=hsFPwwUWtOcRV/62lrdP4avVRQnAvUJsyV/HyjZKc8twDYnL+25DYeYNe6xHUXykpj
 5MlZF+QCZJut5NSnSYxJ/qTx3rELbmd4q4rdh7uVeB6AmZwtuf1Qfyii39RZ8NALurKE
 PlrOfMyaells4G7TCAfYfrW1jW8IJD7F5zOZ9RiMNEpplFLFoVTCgloJ/A59NiblfS37
 IwPeQgOn3v7HLi3yFFsIEx4UGDYHStyy51/0ljKZI5lNhH+sID+hAyJ7pPJON+2oVyrC
 J0GTlw0veph5T8Ib3NojIAF5eDttgJ2y9KwhpqQS7WLPiTmeFdQ2THMkxd/+U9suaT/+
 QXQg==
X-Gm-Message-State: AB4q+uGzxYyx+ui7WbqPgIImR6JwLneNs2kRtVsohWhYqAp33JgKTEUE
 Nm5PpAVH4BG0K8LzqrkRgdV1kCp2CTR+wH8NSheeMPzVcf+6TQ0V4qcqYeOg2G8k8uYTNEWt99u
 oktg9xrgXksy1CMcmZC5Ey47hTU6m838=
X-Gm-Gg: AZFdTZfUXrDfJJPI73y4lEFYoPmotaXr+BTNkrxxw+6qOGhwoA1jwNJoNqS4B32YNFu
 WKQxz81exsuE2BTNcKCCNHZTt3XxUd6ZUeHNnCJhe6YFTtQr5+g1MZcGDGL3ar4FVmRoHFlPNGd
 Phm3zbw7DpD/JhcQXPrsg8hAJMFOnzI5qXbR/6jngli3+1ViGdDpnHZ41uBSB9vCEK5Fi2ssORt
 ZT16TXDhUW1oLSWp31hw68TD7YI2NiPxXA/Jn7XhRK3hc8aq1xeRwRcHGRwOYogm8wDt6ZEpJ63
 jhWSo/9UIlyJaQp5yZLlunKfkuAvCw/Nn2nTGayqelMDD5ExfYldocKTCJhgbi27Qn0gOOo5lCw
 h3HEaaA9H7gWp0ESDYxR3aiKk7CroIDNlOQP1EvuspVz6r+XXJEaigrCn10U=
X-Received: by 2002:a17:907:b40e:b0:c56:4e60:6165 with SMTP id
 a640c23a62f3a-c56bf43f352mr130398366b.1.1797591341741; Fri, 18 Dec 2026
 02:55:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201115128.597068-1-lovemirae94@gmail.com>
 <ayRqwlgNaIpQZ-dX@cxlqual> <ayRrqEt4mRTuJzoN@cxlqual>
In-Reply-To: <ayRrqEt4mRTuJzoN@cxlqual>
From: =?UTF-8?B?66+4656Y7JWE7J6Q?= <lovemirae94@gmail.com>
Date: Fri, 18 Dec 2026 19:55:29 +0900
X-Gm-Features: Aa3M54qHs7RqJFnaBXrqxC60z7d4Flg7Yacrka1nusFvT-TFp8z69PZEtzbp3ZI
Message-ID: <CAAEb7DpivJ+fKsnZqSBCayTpXUte=CGJRorXA14NXczCf=SwOg@mail.gmail.com>
Subject: Re: [PATCH] hw/cxl: reset the CXL Device DVSEC on Conventional Reset
To: Anisa Su <anisa.su887@gmail.com>
Cc: qemu-devel@nongnu.org, jic23@kernel.org, linux-cxl@vger.kernel.org, 
 junjie.cao@linux.dev
Content-Type: multipart/alternative; boundary="000000000000603b230662e659aa"
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=lovemirae94@gmail.com; helo=mail-ej1-x631.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000603b230662e659aa
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for testing and reviewing this.

I checked the references against r4.0 and the section and table
numbers are the same, so v2 only switches them to r4.0:

https://lore.kernel.org/qemu-devel/20261218102433.262208-1-lovemirae94@gmai=
l.com/

Mirae

2026=EB=85=84 12=EC=9B=94 18=EC=9D=BC (=EA=B8=88) =EC=98=A4=EC=A0=84 8:06, =
Anisa Su <anisa.su887@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:

> On Fri, Dec 18, 2026 at 08:05:38AM +0900, Anisa Su wrote:
> > On Tue, Dec 01, 2026 at 08:51:28PM +0900, Mirae Lim wrote:
> > > The guest-writable fields of the CXL Device DVSEC (CXL r3.1 Section
> > > 8.1.3) keep the values written by the previous guest across a system
> > > reset or Secondary Bus Reset.
> > >
> > > Linux writes only Mem_Enable in the DVSEC Control register.  On the
> > > first boot Mem_Enable is 0, so Linux enables HDM decoding and sets
> > > Mem_Enable to 1.  After a reboot Mem_Enable is still 1, so Linux take=
s
> > > the device to be already configured through the DVSEC Range registers
> > > and checks that those ranges fall inside a CFMWS.  Range Base is 0,
> > > which is outside every CFMWS, and the endpoint fails to probe:
> > >
> > >   cxl_pci 0000:0d:00.0: Range register decodes outside platform
> defined CXL ranges.
> > >   cxl_mem mem0: endpoint2 failed probe
> > >
> > > Restore Control to its initial value in ct3d_reset_hold(), which
> > > clears Mem_Enable.  Control2, Lock and the Range 1/2 Base registers
> > > are also guest-writable (cxl_component_create_dvsec() gives them a
> > > write mask), so reset them to 0 along with it.  The DVSEC location
> > > comes from the range recorded when the DVSEC was created
> > > (cxl_cstate.dvsecs[PCIE_CXL_DEVICE_DVSEC]) and the field offsets from
> > > CXLDVSECDevice, so nothing depends on the current config space layout=
.
> > > Only these fields are written; the DVSEC header and the capability
> > > chain are left intact.  Rebuilding the DVSEC instead, as Li Zhijian's
> > > 2024 patch for this problem did, rewrites the extended capability nex=
t
> > > pointer and drops the CDAT DOE capability that follows it.
> > >
> > > The initial Control value is shared with build_dvsecs() through
> > > CXL_DEVICE_DVSEC_CTRL_RESET.
> > >
> > > Lock is RWO (CXL r3.1 Table 8-1) and is cleared upon a Conventional
> > > Reset (Section 8.1.3.6), so the reset runs after the RESET_TYPE_WAKEU=
P
> > > early return.
> > >
> > > Fixes: e1706ea83da0 ("hw/cxl/device: Add a memory device (8.2.8.5)")
> > > Signed-off-by: Mirae Lim <lovemirae94@gmail.com>
> > Hi Mirae,
> >
> > This patch looks good to me. I was able to reproduce the failure and
> > confirm this patch fixes it with this patch applied on current master
> > (e2374801a) and kernel =3D v7.4-rc7 with topo=3Dsingle cxl-type3 under
> > pxb-cxl/cxl-rp and tracing enabled for pci_cfg_write via:
> >       -trace enable=3Dpci_cfg_write,file=3D$OUT/trace.log
> >
> > Without the patch, the kernel sets the control register to 0x6 only on
> > the first boot, which seen in trace.log. The following appears once in
> the file,
> > across multiple reboots:
> >
> > pci_cfg_write cxl-type3 0d:00.0 @0x10c <- 0x6
> >
> > Where 0x100 is the start of CXL Device DVSEC, so with the control
> > register offset of 0Ch, the control register is at 0x10c.
> >
> > With the patch applied, the endpoint2 probe succeeds on reboot because
> the
> > kernel sees the Mem_Enable is clear and sets it, so the
> > trace file has "pci_cfg_write cxl-type3 0d:00.0 @0x10c <- 0x6" multiple
> > times.
> >
> > Tested-by: Anisa Su <anisa.su@samsung.com>
> > Reviewed-by: Anisa Su <anisa.su@samsung.com>
> >
> Oh one thing I forgot: I think it's preferred to use the latest released
> spec for the references (r4.0). I think the section and table numbers
> haven't changed, so you should just be able to find/replace r3.1 with
> r4.0
>
> - Anisa
> > > ---
> > >
> > > Notes:
> > >     Earlier attempt by Li Zhijian (2024).  v2 was dropped from the CX=
L
> tree
> > >     because it broke the CDAT DOE:
> > >       v1:
> https://www.mail-archive.com/qemu-devel@nongnu.org/msg1034316.html
> > >       v2:
> https://www.mail-archive.com/qemu-devel@nongnu.org/msg1035281.html
> > >       dropped from tree:
> https://www.mail-archive.com/qemu-devel@nongnu.org/msg1059233.html
> > >
> > >     Testing:
> > >     - Reproduced the endpoint2 probe failure on v11.2.0-rc2 without
> this
> > >       patch.
> > >     - With this patch, 3 guest reboots and a system_reset all pass.
> > >     - Checked the five reset fields directly with setpci.
> > >     - Also checked with sn=3D set, where the CXL Device DVSEC is at
> 0x10c.
> > >     - Setting Secondary Bus Reset in the root port's Bridge Control
> > >       register restores the five fields as well.
> > >     - cxl-test passes.
> > >
> > >     Not covered:
> > >     - Root port, USP and DSP DVSECs are not handled.
> > >     - RWL behaviour (fields becoming read-only once Lock is set) is n=
ot
> > >       implemented.
> > >
> > >  hw/mem/cxl_type3.c | 30 +++++++++++++++++++++++++++++-
> > >  1 file changed, 29 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/hw/mem/cxl_type3.c b/hw/mem/cxl_type3.c
> > > index 1ff01121f8..82a7a72d6e 100644
> > > --- a/hw/mem/cxl_type3.c
> > > +++ b/hw/mem/cxl_type3.c
> > > @@ -334,6 +334,13 @@ static void ct3d_config_write(PCIDevice *pci_dev=
,
> uint32_t addr, uint32_t val,
> > >   */
> > >  #define UI64_NULL ~(0ULL)
> > >
> > > +/*
> > > + * Initial value of the CXL Device DVSEC Control register (CXL r3.1
> Section
> > > + * 8.1.3.2), used both when the DVSEC is built and when it is reset.
> > > + * Only IO_Enable is set.
> > > + */
> > > +#define CXL_DEVICE_DVSEC_CTRL_RESET 0x2
> > > +
> > >  static void build_dvsecs(CXLType3Dev *ct3d)
> > >  {
> > >      CXLComponentState *cxl_cstate =3D &ct3d->cxl_cstate;
> > > @@ -371,7 +378,7 @@ static void build_dvsecs(CXLType3Dev *ct3d)
> > >
> > >      dvsec =3D (uint8_t *)&(CXLDVSECDevice){
> > >          .cap =3D 0x1e,
> > > -        .ctrl =3D 0x2,
> > > +        .ctrl =3D CXL_DEVICE_DVSEC_CTRL_RESET,
> > >          .status2 =3D 0x2,
> > >          .range1_size_hi =3D range1_size_hi,
> > >          .range1_size_lo =3D range1_size_lo,
> > > @@ -1343,6 +1350,7 @@ static void ct3d_reset_hold(Object *obj,
> ResetType type)
> > >      CXLType3Class *cvc =3D CXL_TYPE3_GET_CLASS(obj);
> > >      uint32_t *reg_state =3D ct3d->cxl_cstate.crb.cache_mem_registers=
;
> > >      uint32_t *write_msk =3D
> ct3d->cxl_cstate.crb.cache_mem_regs_write_mask;
> > > +    uint8_t *dvsec;
> > >
> > >      if (cvc->parent_phases.hold) {
> > >          cvc->parent_phases.hold(obj, type);
> > > @@ -1382,6 +1390,26 @@ static void ct3d_reset_hold(Object *obj,
> ResetType type)
> > >          return;
> > >      }
> > >
> > > +    /*
> > > +     * Restore the guest-writable fields of the CXL Device DVSEC (CX=
L
> r3.1
> > > +     * Section 8.1.3) to their initial values, so that a guest
> booting after
> > > +     * the reset does not find the Control, Lock and Range Base
> values left
> > > +     * by the previous one.  Lock is RWO and must only be cleared by=
 a
> > > +     * Conventional Reset, hence this placement after the wakeup
> check.
> > > +     * The header, Capability, Status and Range Size fields are
> read-only
> > > +     * or device-defined and are left as they are.
> > > +     */
> > > +    dvsec =3D PCI_DEVICE(obj)->config +
> > > +
> range_lob(&ct3d->cxl_cstate.dvsecs[PCIE_CXL_DEVICE_DVSEC]);
> > > +    pci_set_word(dvsec + offsetof(CXLDVSECDevice, ctrl),
> > > +                 CXL_DEVICE_DVSEC_CTRL_RESET);
> > > +    pci_set_word(dvsec + offsetof(CXLDVSECDevice, ctrl2), 0);
> > > +    pci_set_word(dvsec + offsetof(CXLDVSECDevice, lock), 0);
> > > +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range1_base_hi), 0=
);
> > > +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range1_base_lo), 0=
);
> > > +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range2_base_hi), 0=
);
> > > +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range2_base_lo), 0=
);
> > > +
> > >      cxl_discard_all_event_records(&ct3d->cxl_dstate);
> > >      for (int i =3D 0; i < CXL_EVENT_TYPE_MAX; i++) {
> > >          ct3d->cxl_dstate.event_logs[i].irq_enabled =3D false;
> > >
> > > base-commit: fae886567b48c672977acde6b775dd7e2d2121c1
> > > --
> > > 2.34.1
> > >
>

--000000000000603b230662e659aa
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thanks for testing and reviewing this.<br><br>I checked th=
e references against r4.0 and the section and table<br>numbers are the same=
, so v2 only switches them to r4.0:<br><br><a href=3D"https://lore.kernel.o=
rg/qemu-devel/20261218102433.262208-1-lovemirae94@gmail.com/">https://lore.=
kernel.org/qemu-devel/20261218102433.262208-1-lovemirae94@gmail.com/</a><br=
><br>Mirae</div><br><div class=3D"gmail_quote gmail_quote_container"><div d=
ir=3D"ltr" class=3D"gmail_attr">2026=EB=85=84 12=EC=9B=94 18=EC=9D=BC (=EA=
=B8=88) =EC=98=A4=EC=A0=84 8:06, Anisa Su &lt;<a href=3D"mailto:anisa.su887=
@gmail.com">anisa.su887@gmail.com</a>&gt;=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=
=B1:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Fri, Dec=
 18, 2026 at 08:05:38AM +0900, Anisa Su wrote:<br>
&gt; On Tue, Dec 01, 2026 at 08:51:28PM +0900, Mirae Lim wrote:<br>
&gt; &gt; The guest-writable fields of the CXL Device DVSEC (CXL r3.1 Secti=
on<br>
&gt; &gt; 8.1.3) keep the values written by the previous guest across a sys=
tem<br>
&gt; &gt; reset or Secondary Bus Reset.<br>
&gt; &gt; <br>
&gt; &gt; Linux writes only Mem_Enable in the DVSEC Control register.=C2=A0=
 On the<br>
&gt; &gt; first boot Mem_Enable is 0, so Linux enables HDM decoding and set=
s<br>
&gt; &gt; Mem_Enable to 1.=C2=A0 After a reboot Mem_Enable is still 1, so L=
inux takes<br>
&gt; &gt; the device to be already configured through the DVSEC Range regis=
ters<br>
&gt; &gt; and checks that those ranges fall inside a CFMWS.=C2=A0 Range Bas=
e is 0,<br>
&gt; &gt; which is outside every CFMWS, and the endpoint fails to probe:<br=
>
&gt; &gt; <br>
&gt; &gt;=C2=A0 =C2=A0cxl_pci 0000:0d:00.0: Range register decodes outside =
platform defined CXL ranges.<br>
&gt; &gt;=C2=A0 =C2=A0cxl_mem mem0: endpoint2 failed probe<br>
&gt; &gt; <br>
&gt; &gt; Restore Control to its initial value in ct3d_reset_hold(), which<=
br>
&gt; &gt; clears Mem_Enable.=C2=A0 Control2, Lock and the Range 1/2 Base re=
gisters<br>
&gt; &gt; are also guest-writable (cxl_component_create_dvsec() gives them =
a<br>
&gt; &gt; write mask), so reset them to 0 along with it.=C2=A0 The DVSEC lo=
cation<br>
&gt; &gt; comes from the range recorded when the DVSEC was created<br>
&gt; &gt; (cxl_cstate.dvsecs[PCIE_CXL_DEVICE_DVSEC]) and the field offsets =
from<br>
&gt; &gt; CXLDVSECDevice, so nothing depends on the current config space la=
yout.<br>
&gt; &gt; Only these fields are written; the DVSEC header and the capabilit=
y<br>
&gt; &gt; chain are left intact.=C2=A0 Rebuilding the DVSEC instead, as Li =
Zhijian&#39;s<br>
&gt; &gt; 2024 patch for this problem did, rewrites the extended capability=
 next<br>
&gt; &gt; pointer and drops the CDAT DOE capability that follows it.<br>
&gt; &gt; <br>
&gt; &gt; The initial Control value is shared with build_dvsecs() through<b=
r>
&gt; &gt; CXL_DEVICE_DVSEC_CTRL_RESET.<br>
&gt; &gt; <br>
&gt; &gt; Lock is RWO (CXL r3.1 Table 8-1) and is cleared upon a Convention=
al<br>
&gt; &gt; Reset (Section 8.1.3.6), so the reset runs after the RESET_TYPE_W=
AKEUP<br>
&gt; &gt; early return.<br>
&gt; &gt; <br>
&gt; &gt; Fixes: e1706ea83da0 (&quot;hw/cxl/device: Add a memory device (8.=
2.8.5)&quot;)<br>
&gt; &gt; Signed-off-by: Mirae Lim &lt;<a href=3D"mailto:lovemirae94@gmail.=
com" target=3D"_blank">lovemirae94@gmail.com</a>&gt;<br>
&gt; Hi Mirae,<br>
&gt; <br>
&gt; This patch looks good to me. I was able to reproduce the failure and<b=
r>
&gt; confirm this patch fixes it with this patch applied on current master<=
br>
&gt; (e2374801a) and kernel =3D v7.4-rc7 with topo=3Dsingle cxl-type3 under=
<br>
&gt; pxb-cxl/cxl-rp and tracing enabled for pci_cfg_write via:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0-trace enable=3Dpci_cfg_write,file=3D$OUT/tr=
ace.log<br>
&gt; <br>
&gt; Without the patch, the kernel sets the control register to 0x6 only on=
<br>
&gt; the first boot, which seen in trace.log. The following appears once in=
 the file,<br>
&gt; across multiple reboots:<br>
&gt; <br>
&gt; pci_cfg_write cxl-type3 0d:00.0 @0x10c &lt;- 0x6<br>
&gt; <br>
&gt; Where 0x100 is the start of CXL Device DVSEC, so with the control<br>
&gt; register offset of 0Ch, the control register is at 0x10c.<br>
&gt; <br>
&gt; With the patch applied, the endpoint2 probe succeeds on reboot because=
 the<br>
&gt; kernel sees the Mem_Enable is clear and sets it, so the<br>
&gt; trace file has &quot;pci_cfg_write cxl-type3 0d:00.0 @0x10c &lt;- 0x6&=
quot; multiple<br>
&gt; times.<br>
&gt; <br>
&gt; Tested-by: Anisa Su &lt;<a href=3D"mailto:anisa.su@samsung.com" target=
=3D"_blank">anisa.su@samsung.com</a>&gt;<br>
&gt; Reviewed-by: Anisa Su &lt;<a href=3D"mailto:anisa.su@samsung.com" targ=
et=3D"_blank">anisa.su@samsung.com</a>&gt;<br>
&gt; <br>
Oh one thing I forgot: I think it&#39;s preferred to use the latest release=
d<br>
spec for the references (r4.0). I think the section and table numbers<br>
haven&#39;t changed, so you should just be able to find/replace r3.1 with<b=
r>
r4.0<br>
<br>
- Anisa<br>
&gt; &gt; ---<br>
&gt; &gt; <br>
&gt; &gt; Notes:<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0Earlier attempt by Li Zhijian (2024).=C2=A0 v2=
 was dropped from the CXL tree<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0because it broke the CDAT DOE:<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0v1: <a href=3D"https://www.mail-archive=
.com/qemu-devel@nongnu.org/msg1034316.html" rel=3D"noreferrer" target=3D"_b=
lank">https://www.mail-archive.com/qemu-devel@nongnu.org/msg1034316.html</a=
><br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0v2: <a href=3D"https://www.mail-archive=
.com/qemu-devel@nongnu.org/msg1035281.html" rel=3D"noreferrer" target=3D"_b=
lank">https://www.mail-archive.com/qemu-devel@nongnu.org/msg1035281.html</a=
><br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0dropped from tree: <a href=3D"https://w=
ww.mail-archive.com/qemu-devel@nongnu.org/msg1059233.html" rel=3D"noreferre=
r" target=3D"_blank">https://www.mail-archive.com/qemu-devel@nongnu.org/msg=
1059233.html</a><br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0Testing:<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0- Reproduced the endpoint2 probe failure on v1=
1.2.0-rc2 without this<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0patch.<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0- With this patch, 3 guest reboots and a syste=
m_reset all pass.<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0- Checked the five reset fields directly with =
setpci.<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0- Also checked with sn=3D set, where the CXL D=
evice DVSEC is at 0x10c.<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0- Setting Secondary Bus Reset in the root port=
&#39;s Bridge Control<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0register restores the five fields as we=
ll.<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0- cxl-test passes.<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0Not covered:<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0- Root port, USP and DSP DVSECs are not handle=
d.<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0- RWL behaviour (fields becoming read-only onc=
e Lock is set) is not<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0implemented.<br>
&gt; &gt; <br>
&gt; &gt;=C2=A0 hw/mem/cxl_type3.c | 30 +++++++++++++++++++++++++++++-<br>
&gt; &gt;=C2=A0 1 file changed, 29 insertions(+), 1 deletion(-)<br>
&gt; &gt; <br>
&gt; &gt; diff --git a/hw/mem/cxl_type3.c b/hw/mem/cxl_type3.c<br>
&gt; &gt; index 1ff01121f8..82a7a72d6e 100644<br>
&gt; &gt; --- a/hw/mem/cxl_type3.c<br>
&gt; &gt; +++ b/hw/mem/cxl_type3.c<br>
&gt; &gt; @@ -334,6 +334,13 @@ static void ct3d_config_write(PCIDevice *pci=
_dev, uint32_t addr, uint32_t val,<br>
&gt; &gt;=C2=A0 =C2=A0*/<br>
&gt; &gt;=C2=A0 #define UI64_NULL ~(0ULL)<br>
&gt; &gt;=C2=A0 <br>
&gt; &gt; +/*<br>
&gt; &gt; + * Initial value of the CXL Device DVSEC Control register (CXL r=
3.1 Section<br>
&gt; &gt; + * 8.1.3.2), used both when the DVSEC is built and when it is re=
set.<br>
&gt; &gt; + * Only IO_Enable is set.<br>
&gt; &gt; + */<br>
&gt; &gt; +#define CXL_DEVICE_DVSEC_CTRL_RESET 0x2<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 static void build_dvsecs(CXLType3Dev *ct3d)<br>
&gt; &gt;=C2=A0 {<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 CXLComponentState *cxl_cstate =3D &amp;ct3d-&=
gt;cxl_cstate;<br>
&gt; &gt; @@ -371,7 +378,7 @@ static void build_dvsecs(CXLType3Dev *ct3d)<b=
r>
&gt; &gt;=C2=A0 <br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 dvsec =3D (uint8_t *)&amp;(CXLDVSECDevice){<b=
r>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 .cap =3D 0x1e,<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 .ctrl =3D 0x2,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 .ctrl =3D CXL_DEVICE_DVSEC_CTRL_RESE=
T,<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 .status2 =3D 0x2,<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 .range1_size_hi =3D range1_size=
_hi,<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 .range1_size_lo =3D range1_size=
_lo,<br>
&gt; &gt; @@ -1343,6 +1350,7 @@ static void ct3d_reset_hold(Object *obj, Re=
setType type)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 CXLType3Class *cvc =3D CXL_TYPE3_GET_CLASS(ob=
j);<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 uint32_t *reg_state =3D ct3d-&gt;cxl_cstate.c=
rb.cache_mem_registers;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 uint32_t *write_msk =3D ct3d-&gt;cxl_cstate.c=
rb.cache_mem_regs_write_mask;<br>
&gt; &gt; +=C2=A0 =C2=A0 uint8_t *dvsec;<br>
&gt; &gt;=C2=A0 <br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 if (cvc-&gt;parent_phases.hold) {<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cvc-&gt;parent_phases.hold(obj,=
 type);<br>
&gt; &gt; @@ -1382,6 +1390,26 @@ static void ct3d_reset_hold(Object *obj, R=
esetType type)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt;=C2=A0 <br>
&gt; &gt; +=C2=A0 =C2=A0 /*<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0* Restore the guest-writable fields of the C=
XL Device DVSEC (CXL r3.1<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0* Section 8.1.3) to their initial values, so=
 that a guest booting after<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0* the reset does not find the Control, Lock =
and Range Base values left<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0* by the previous one.=C2=A0 Lock is RWO and=
 must only be cleared by a<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0* Conventional Reset, hence this placement a=
fter the wakeup check.<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0* The header, Capability, Status and Range S=
ize fields are read-only<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0* or device-defined and are left as they are=
.<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0*/<br>
&gt; &gt; +=C2=A0 =C2=A0 dvsec =3D PCI_DEVICE(obj)-&gt;config +<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 range_lob(&amp;ct3d-&g=
t;cxl_cstate.dvsecs[PCIE_CXL_DEVICE_DVSEC]);<br>
&gt; &gt; +=C2=A0 =C2=A0 pci_set_word(dvsec + offsetof(CXLDVSECDevice, ctrl=
),<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0CX=
L_DEVICE_DVSEC_CTRL_RESET);<br>
&gt; &gt; +=C2=A0 =C2=A0 pci_set_word(dvsec + offsetof(CXLDVSECDevice, ctrl=
2), 0);<br>
&gt; &gt; +=C2=A0 =C2=A0 pci_set_word(dvsec + offsetof(CXLDVSECDevice, lock=
), 0);<br>
&gt; &gt; +=C2=A0 =C2=A0 pci_set_long(dvsec + offsetof(CXLDVSECDevice, rang=
e1_base_hi), 0);<br>
&gt; &gt; +=C2=A0 =C2=A0 pci_set_long(dvsec + offsetof(CXLDVSECDevice, rang=
e1_base_lo), 0);<br>
&gt; &gt; +=C2=A0 =C2=A0 pci_set_long(dvsec + offsetof(CXLDVSECDevice, rang=
e2_base_hi), 0);<br>
&gt; &gt; +=C2=A0 =C2=A0 pci_set_long(dvsec + offsetof(CXLDVSECDevice, rang=
e2_base_lo), 0);<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 cxl_discard_all_event_records(&amp;ct3d-&gt;c=
xl_dstate);<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 for (int i =3D 0; i &lt; CXL_EVENT_TYPE_MAX; =
i++) {<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ct3d-&gt;cxl_dstate.event_logs[=
i].irq_enabled =3D false;<br>
&gt; &gt; <br>
&gt; &gt; base-commit: fae886567b48c672977acde6b775dd7e2d2121c1<br>
&gt; &gt; -- <br>
&gt; &gt; 2.34.1<br>
&gt; &gt; <br>
</blockquote></div>

--000000000000603b230662e659aa--

