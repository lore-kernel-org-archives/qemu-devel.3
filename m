Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66914606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 01:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eo/YYjzS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfRzT-0005an-KB; Sun, 20 Dec 2026 20:15:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xfRzO-0005Zc-9J
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 20:14:58 -0500
Received: from mail-lr2-x03.google.com ([2a00:1450:4864:38::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xfRzI-0001vX-09
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 20:14:58 -0500
Received: by mail-lr2-x03.google.com with SMTP id
 38308e7fff4ca-3b03a8807b1so24553721fa.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 17:14:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797815688; cv=none;
 d=google.com; s=arc-20260327;
 b=oamyYyn6k+tXIrkpwTCidb17d2I46QpwlgyP2cg/Fvp88z4YwjcUBiIkPqjO6fi4zN
 Muicjyy6zD8pGx6PQih2tPeuvz6rHB6zJO7LyzrRk2LHu1gUeBRTCuwmiurzJdZ3Zh17
 IzdkNGtySk+CgqW7q36gFTAVj7p8/+r7fWDIchL+kQOnCIXcel0D47HvZnFvzi7DBBgS
 E1/bjA/5Sc9Z6TtdEQRgZCCZczrDevPdPu5ANgjht2NFbZvqRs492umZsq5lHpNg0rWT
 pLmtmHvciUpwxjj/5gXfhAAN7JeQ7T66gOGMGA5Yc4U9wa9uAIPpg5LemsuME6mwtYw8
 hAZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=QnGUISEjfTXUD5TEhFXRNpLM9iyLaJ39HgaAPfiJXh0=;
 fh=+XKnFxBNp0qDH1bpVya0y/+96W6Zt7HSnajeBNRVQeM=;
 b=FlPQ73dSknNpBe+Qcd0YhYbNO6iD5K4iTO2gV4VAnG6bjNtNMkyYRCNnnH0MGpxCAN
 5Jnau+VZGHD30HazKNtNsZ9bUPgG69TqEse36vXlVorHK1UX63oTUb0gPlWoB899UyPH
 Sw1qfKBWJLiNCmgHJWnZS0aVkwidICzMivWmiSy83l6gVTuGlyqZ21xGAz6RzLHF85Ai
 Y+bD/s5yOpaKZSNGoSzH3r0BwPK9mdyDj40gXIimG2p48OXxAj7TpkS1BH6mTT5KmmyM
 MRuaLRnLPjKFEWmchgwx6lPJ728zyuAsyC+ZlPjfhX1iryUcqTYwUzJ1Kt+4ofkVYWnV
 SEIg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797815688; x=1798420488; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=QnGUISEjfTXUD5TEhFXRNpLM9iyLaJ39HgaAPfiJXh0=;
 b=Eo/YYjzSz7Ff9fGsVq6nlbCyG7H+fymxO+A8zamPerkO3uF9nf4P0hrV1szQzzUYDe
 QjXuHTjXd5ojSIIX7A1q5yZkay8zMms7jVq/c43yAr44UevmnnYPohcAT9aAOlBMHvLq
 fgC137UZeqjB8HZBJS6sSQQIkRVh3Bs0vFjHhW8JppTGtsoYH25Y0KTK68LE5zLw6KZd
 cDf15rUJYzo1gDIypD2yOBhekya79DbZGHfPjZY1SdFio+v6jTg6RwlJbbRMvzTfeack
 lDk0PtBPpi8XnnK9lYdb8YRS9rydUIGUIutX2spawqr1yLBwiJQFzV0DgL2r/ytMkNR9
 sX6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797815688; x=1798420488;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=QnGUISEjfTXUD5TEhFXRNpLM9iyLaJ39HgaAPfiJXh0=;
 b=A/xVu5h+klmWqeoPcTQyKdfuJm+YXWzysK7jLrZ9x2xrMekPctp2i2yGqPKcpClnoW
 Zg369/rDF0IboBDGsNiaxDDEtmPvHEnBP/dquoX3BhbicVsrD+6tJHanmEH4kNiyPLv/
 195p1W0tBWPZJOMIKfF5zd+8L7dYbjl+7xSj7cpXWCx2/yDRE/XLV0r1ffBIa6WAtDDL
 B+2zGNg3mC1ToHRyfsTlj983kdV1UoS8UsLOBML1qbVQDYZOY397+MT4aAQxrhP08/gf
 F4WRT8+Ph1NgxuCBOET6RWpAly9bJ4HXLJr0WZbzwz/nmgRoylSihf9S/O6CDWaOLJbU
 uucg==
X-Forwarded-Encrypted: i=1;
 AL+hErF74L0YSF13KkLhakNQbzaQdQD85M5BjV3UP2AzBItVHLc1oHC4Sze9tRHxfz4mJTmM7XNIno0/bXQf@nongnu.org
X-Gm-Message-State: AB4q+uFqRVAu1uRjRk04DYyV192gOQhZ7F+mMKV5pDI5xCutFJxqA/g0
 8zfMwlv1CUqAMqDToUPr4uaN6Ov+1g9vpM3Cs+aXtLPDwKLlM5ODb9xlYPnojRfAwjE9VjWRHDT
 93/fu78M8NMO3h1lKtAm/u07OAIDzbcs=
X-Gm-Gg: AZFdTZewWLDgUWjXadlZiL6KnjWV2UOvpSizhOc4wSsaCIjvk95xzDncmwUI+54TlLM
 1F9df9yW2rhnIJGCsDuNtfvhRkyLvweVV/lQ1UTihiYqiAJRVGjpw0WgOt1mLg3h6DGgJXM8BZt
 KQdsQF7nq2dkmF/tPuJFZN0v54sznoCTjbrdYs8z8ONFEdKftsnVmq05eaQL7cKbnoZ+SU4cBsu
 cVV2yrF+qdWIj6GRhHdFruUEbWvT5wK2QXPe0SL+aOGc3BEynmkAX0FU/QVXomPYkaTJsC5IyM3
 rWd/CmXD/KZp0qBxf+0ORzAq48ZF3kUxVwIfmxtXfqISdUUWigi+U7qKauPVJFlUwC+gYM0NFxq
 dnshfi+zFEP09tcgvdJmQ8v34ij08VJG1A/DdRzEoMu/yYjTrOY/0d2TIyateCUADe8FzMXagcM
 8HQQPanQ==
X-Received: by 2002:a05:6512:6193:b0:5c5:1042:f306 with SMTP id
 2adb3069b0e04-5c580a4761fmr984646e87.53.1797815687613; Sun, 20 Dec 2026
 17:14:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217035018.358966-1-fritchleybohrer@gmail.com>
 <20261217035018.358966-3-fritchleybohrer@gmail.com>
 <b90ba921-e644-4523-9390-bd03bf082e37@oss.qualcomm.com>
In-Reply-To: <b90ba921-e644-4523-9390-bd03bf082e37@oss.qualcomm.com>
From: Zephyr Li <fritchleybohrer@gmail.com>
Date: Mon, 21 Dec 2026 09:14:36 +0800
X-Gm-Features: Aa3M54pOZZ_0AVzKJOavYkH0xDw3I_XdzzKf9wUH6IQgPocJQeMZVVJBzWSvGCI
Message-ID: <CAN4PorXVQ8G_NBVHAv3AvEg6pF6FkM=uNEZ24SZHZTLngP5_NQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] hw/riscv/iommu: Fix MSI translation for debug requests
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, Fabiano Rosas <farosas@suse.de>, 
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-riscv@nongnu.org, qemu-devel@nongnu.org
Content-Type: multipart/alternative; boundary="0000000000006e91fb06631a9566"
Received-SPF: pass client-ip=2a00:1450:4864:38::3;
 envelope-from=fritchleybohrer@gmail.com; helo=mail-lr2-x03.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001,
 T_FILL_THIS_FORM_SHORT=0.01 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000006e91fb06631a9566
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Daniel,

Thanks for the review!

I'll rebase the series on top of riscv-to-apply.next and resend it as v2,
keeping your Reviewed-by tags.

Thanks,
Zephyr

On Fri, Dec 18, 2026 at 9:26=E2=80=AFPM Daniel Henrique Barboza <
daniel.barboza@oss.qualcomm.com> wrote:

>
>
> On 12/17/2026 12:50 AM, Zephyr Li wrote:
> > Register-based debug translation requests do not correctly handle
> > addresses matching virtual interrupt files.
> >
> > According to the RISC-V IOMMU specification, debug translation must
> > return the translated physical page number for valid Basic MSI PTEs
> > and report transaction type disallowed (cause 260) for valid MRIF MSI
> > PTEs.
> >
> > Reuse the MSI PTE fetching helper to resolve debug translations
> > without delivering an interrupt. Bypass the IOTLB lookup for debug
> > requests when MSI address translation is enabled, as cached DMA
> > translations lack the GPA needed for MSI address matching.
> >
> > Add qtest coverage for G-stage-only and nested translation modes, both
> > NW settings, and debug requests following DMA reads that populate the
> > IOTLB. Verify that debug translation does not modify the MRIF or
> > deliver an MSI.
> >
> > Fixes: a7aa525b93c3 ("hw/riscv/riscv-iommu: add DBG support")
> > Resolves: https://gitlab.com/qemu-project/qemu/-/issues/3571
> > Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>
> > ---
>
> Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
>
>
> ps: the patch applied with a conflict in iommu-riscv-test.c in this branc=
h:
>
> https://github.com/alistair23/qemu, branch riscv-to-apply.next
>
> It was a trivial conflict.  I believe Alistair queued another IOMMU patch
> you
> sent previously and that file has additional changes.
>
> If you could rebase these patches on top of that branch, and re-send the
> patches
> as v2, that would be great.  Keep my r-bs after the rebase too.
>
>
> Thanks,
> Daniel
>
>
>
> >   hw/riscv/riscv-iommu.c         |  79 +++++++----
> >   tests/qtest/iommu-riscv-test.c | 233 ++++++++++++++++++++++++++++++--=
-
> >   2 files changed, 269 insertions(+), 43 deletions(-)
> >
> > diff --git a/hw/riscv/riscv-iommu.c b/hw/riscv/riscv-iommu.c
> > index df5e491..473c509 100644
> > --- a/hw/riscv/riscv-iommu.c
> > +++ b/hw/riscv/riscv-iommu.c
> > @@ -276,10 +276,11 @@ static hwaddr riscv_iommu_napot_page_mask(hwaddr
> ppn, hwaddr addr, hwaddr *out)
> >    * @s        : IOMMU Device State
> >    * @ctx      : Translation context for device id and process address
> space id.
> >    * @iotlb    : translation data: physical address and access mode.
> > + * @debug    : register-based debug translation request.
> >    * @return   : success or fault cause code.
> >    */
> >   static int riscv_iommu_spa_fetch(RISCVIOMMUState *s, RISCVIOMMUContex=
t
> *ctx,
> > -    IOMMUTLBEntry *iotlb)
> > +    IOMMUTLBEntry *iotlb, bool debug)
> >   {
> >       IOMMUAccessFlags trans_perm =3D IOMMU_NONE;
> >       dma_addr_t addr, base;
> > @@ -314,17 +315,10 @@ static int riscv_iommu_spa_fetch(RISCVIOMMUState
> *s, RISCVIOMMUContext *ctx,
> >       en_g =3D gatp !=3D RISCV_IOMMU_DC_IOHGATP_MODE_BARE;
> >
> >       /*
> > -     * Early check for MSI address match when IOVA =3D=3D GPA.
> > -     * Note that the (!en_s) condition means that the MSI
> > -     * page table may only be used when guest pages are
> > -     * mapped using the g-stage page table, whether single-
> > -     * or two-stage paging is enabled. It's unavoidable though,
> > -     * because the spec mandates that we do a first-stage
> > -     * translation before we check the MSI page table, which
> > -     * means we can't do an early MSI check unless we have
> > -     * strictly !en_s.
> > +     * When first-stage translation is Bare, the IOVA is already the
> GPA.
> > +     * Otherwise check for an MSI match after the first-stage walk.
> >        */
> > -    if (!en_s && (req_perm & IOMMU_WO) &&
> > +    if (!en_s && (debug || (req_perm & IOMMU_WO)) &&
> >           riscv_iommu_msi_check(s, ctx, iotlb->iova)) {
> >           iotlb->target_as =3D &s->trap_as;
> >           iotlb->translated_addr =3D iotlb->iova;
> > @@ -553,9 +547,9 @@ static int riscv_iommu_spa_fetch(RISCVIOMMUState *s=
,
> RISCVIOMMUContext *ctx,
> >               iotlb->translated_addr =3D base;
> >
> >               /* Check MSI GPA address match */
> > -            if (pass =3D=3D S_STAGE && (req_perm & IOMMU_WO) &&
> > +            if (pass =3D=3D S_STAGE && (debug || (req_perm & IOMMU_WO)=
) &&
> >                   riscv_iommu_msi_check(s, ctx, base)) {
> > -                /* Trap MSI writes and return GPA address. */
> > +                /* Return the GPA for MSI writes and debug requests. *=
/
> >                   iotlb->target_as =3D &s->trap_as;
> >                   iotlb->addr_mask =3D ~TARGET_PAGE_MASK;
> >                   return 0;
> > @@ -720,6 +714,30 @@ static MemTxResult
> riscv_iommu_msi_pte_fetch(RISCVIOMMUState *s,
> >       return MEMTX_OK;
> >   }
> >
> > +/* Resolve a virtual interrupt file for a register-based debug request=
.
> */
> > +static int riscv_iommu_msi_debug(RISCVIOMMUState *s,
> > +                                 RISCVIOMMUContext *ctx, IOMMUTLBEntry
> *iotlb)
> > +{
> > +    uint64_t gpa =3D iotlb->translated_addr;
> > +    uint64_t pte[2];
> > +    int cause;
> > +
> > +    if (riscv_iommu_msi_pte_fetch(s, ctx, gpa, pte, &cause) !=3D
> MEMTX_OK) {
> > +        return cause;
> > +    }
> > +
> > +    if (get_field(pte[0], RISCV_IOMMU_MSI_PTE_M) =3D=3D
> > +        RISCV_IOMMU_MSI_PTE_M_MRIF) {
> > +        return RISCV_IOMMU_FQ_CAUSE_TTYPE_BLOCKED;
> > +    }
> > +
> > +    iotlb->target_as =3D s->target_as;
> > +    iotlb->translated_addr =3D
> > +        PPN_PHYS(get_field(pte[0], RISCV_IOMMU_MSI_PTE_PPN)) |
> > +        (gpa & ~TARGET_PAGE_MASK);
> > +    return 0;
> > +}
> > +
> >   /* Redirect MSI write for given GPA. */
> >   static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
> >       RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t data,
> > @@ -1746,11 +1764,12 @@ static RISCVIOMMUTransTag
> riscv_iommu_get_transtag(RISCVIOMMUContext *ctx)
> >   }
> >
> >   static int riscv_iommu_translate(RISCVIOMMUState *s, RISCVIOMMUContex=
t
> *ctx,
> > -    IOMMUTLBEntry *iotlb, bool enable_cache)
> > +    IOMMUTLBEntry *iotlb, bool debug)
> >   {
> >       RISCVIOMMUTransTag transtag =3D riscv_iommu_get_transtag(ctx);
> >       RISCVIOMMUEntry *iot;
> >       IOMMUAccessFlags perm =3D IOMMU_NONE;
> > +    bool enable_cache =3D !debug && s->iot_limit > 0;
> >       bool enable_pid;
> >       bool enable_pri;
> >       hwaddr phys =3D 0;
> > @@ -1773,13 +1792,20 @@ static int riscv_iommu_translate(RISCVIOMMUStat=
e
> *s, RISCVIOMMUContext *ctx,
> >           }
> >       }
> >
> > -    qemu_mutex_lock(&s->iot_lock);
> > -    iot =3D riscv_iommu_iot_lookup(ctx, s->iot_cache, iotlb->iova,
> transtag);
> > -    if (iot) {
> > -        perm =3D iot->perm;
> > -        phys =3D iot->phys;
> > +    /*
> > +     * Cached DMA translations lack the GPA needed to identify a virtu=
al
> > +     * interrupt file. Walk again for debug requests with MSI
> translation.
> > +     */
> > +    if (!debug || get_field(ctx->msiptp, RISCV_IOMMU_DC_MSIPTP_MODE) !=
=3D
> > +                  RISCV_IOMMU_DC_MSIPTP_MODE_FLAT) {
> > +        qemu_mutex_lock(&s->iot_lock);
> > +        iot =3D riscv_iommu_iot_lookup(ctx, s->iot_cache, iotlb->iova,
> transtag);
> > +        if (iot) {
> > +            perm =3D iot->perm;
> > +            phys =3D iot->phys;
> > +        }
> > +        qemu_mutex_unlock(&s->iot_lock);
> >       }
> > -    qemu_mutex_unlock(&s->iot_lock);
> >       if (perm !=3D IOMMU_NONE) {
> >           iotlb->translated_addr =3D PPN_PHYS(phys);
> >           iotlb->addr_mask =3D ~TARGET_PAGE_MASK;
> > @@ -1791,10 +1817,14 @@ static int riscv_iommu_translate(RISCVIOMMUStat=
e
> *s, RISCVIOMMUContext *ctx,
> >       riscv_iommu_hpm_incr_ctr(s, ctx, RISCV_IOMMU_HPMEVENT_TLB_MISS);
> >
> >       /* Translate using device directory / page table information. */
> > -    fault =3D riscv_iommu_spa_fetch(s, ctx, iotlb);
> > +    fault =3D riscv_iommu_spa_fetch(s, ctx, iotlb, debug);
> >
> >       if (!fault && iotlb->target_as =3D=3D &s->trap_as) {
> > -        /* Do not cache trapped MSI translations */
> > +        /* Keep trapped MSI translations out of the IOTLB. */
> > +        if (debug) {
> > +            /* Resolve the MSI PTE without delivering an MSI. */
> > +            fault =3D riscv_iommu_msi_debug(s, ctx, iotlb);
> > +        }
> >           goto done;
> >       }
> >
> > @@ -2285,7 +2315,7 @@ static void
> riscv_iommu_process_dbg(RISCVIOMMUState *s)
> >               .addr_mask =3D ~0,
> >               .target_as =3D NULL,
> >           };
> > -        int fault =3D riscv_iommu_translate(s, ctx, &iotlb, false);
> > +        int fault =3D riscv_iommu_translate(s, ctx, &iotlb, true);
> >           if (fault) {
> >               iova =3D RISCV_IOMMU_TR_RESPONSE_FAULT | (((uint64_t) fau=
lt)
> << 10);
> >           } else {
> > @@ -2945,8 +2975,7 @@ static IOMMUTLBEntry
> riscv_iommu_memory_region_translate(
> >           /* Translation disabled or invalid. */
> >           iotlb.addr_mask =3D 0;
> >           iotlb.perm =3D IOMMU_NONE;
> > -    } else if (riscv_iommu_translate(as->iommu, ctx, &iotlb,
> > -                                     as->iommu->iot_limit > 0)) {
> > +    } else if (riscv_iommu_translate(as->iommu, ctx, &iotlb, false)) {
> >           /* Translation disabled or fault reported. */
> >           iotlb.addr_mask =3D 0;
> >           iotlb.perm =3D IOMMU_NONE;
> > diff --git a/tests/qtest/iommu-riscv-test.c
> b/tests/qtest/iommu-riscv-test.c
> > index 1cd753c..7c2e217 100644
> > --- a/tests/qtest/iommu-riscv-test.c
> > +++ b/tests/qtest/iommu-riscv-test.c
> > @@ -1,8 +1,8 @@
> >   /*
> > - * QTest testcase for RISC-V IOMMU with iommu-testdev
> > + * QTest cases for the RISC-V IOMMU
> >    *
> > - * This QTest file is used to test the RISC-V IOMMU with iommu-testdev
> so that
> > - * we can test RISC-V IOMMU without any guest kernel or firmware.
> > + * Use iommu-testdev and EDU to test translation without guest firmwar=
e
> or a
> > + * guest kernel.
> >    *
> >    * Copyright (c) 2026 Chao Liu <chao.liu.zevorn@gmail.com>
> >    *
> > @@ -10,6 +10,7 @@
> >    */
> >
> >   #include "qemu/osdep.h"
> > +#include "qemu/timer.h"
> >   #include "libqos/generic-pcihost.h"
> >   #include "hw/pci/pci_regs.h"
> >   #include "hw/misc/iommu-testdev.h"
> > @@ -25,6 +26,16 @@
> >   #define DBG_TRANSLATED_PA       0x90000000ull
> >   #define DBG_NESTED_GPA          0x200000ull
> >
> > +/* EDU PCI identification and DMA registers. */
> > +#define EDU_VENDOR_ID          0x1234
> > +#define EDU_DEVICE_ID          0x11e8
> > +#define EDU_DMA_SRC            0x80
> > +#define EDU_DMA_DST            0x88
> > +#define EDU_DMA_COUNT          0x90
> > +#define EDU_DMA_CMD            0x98
> > +#define EDU_DMA_START          1
> > +#define EDU_DMA_BUFFER         0x40000
> > +
> >   /* RISC-V virt machine PCI configuration */
> >   #define RISCV_GPEX_PIO_BASE        0x3000000
> >   #define RISCV_BUS_PIO_LIMIT        0x10000
> > @@ -157,15 +168,15 @@ static QPCIDevice
> *find_riscv_iommu_pci(QGenericPCIBus *gbus,
> >       return iommu_dev;
> >   }
> >
> > -static QPCIDevice *find_iommu_testdev(QGenericPCIBus *gbus, QPCIBar
> *bar)
> > +static QPCIDevice *find_test_device(QGenericPCIBus *gbus, QPCIBar *bar=
,
> > +                                   uint16_t vendor, uint16_t device)
> >   {
> >       QPCIDevice *dev =3D NULL;
> >
> > -    g_test_message("Searching for iommu-testdev (vendor=3D0x%04x,
> device=3D0x%04x)",
> > -                   IOMMU_TESTDEV_VENDOR_ID, IOMMU_TESTDEV_DEVICE_ID);
> > +    g_test_message("Searching for PCI device (vendor=3D0x%04x,
> device=3D0x%04x)",
> > +                   vendor, device);
> >
> > -    qpci_device_foreach(&gbus->bus, IOMMU_TESTDEV_VENDOR_ID,
> > -                        IOMMU_TESTDEV_DEVICE_ID, save_fn, &dev);
> > +    qpci_device_foreach(&gbus->bus, vendor, device, save_fn, &dev);
> >       g_assert(dev);
> >
> >       qpci_device_enable(dev);
> > @@ -175,17 +186,18 @@ static QPCIDevice
> *find_iommu_testdev(QGenericPCIBus *gbus, QPCIBar *bar)
> >       return dev;
> >   }
> >
> > -static bool riscv_iommu_test_setup(RiscvIommuTestState *state)
> > +static bool riscv_iommu_test_setup_device(RiscvIommuTestState *state,
> > +                                        const char *device,
> > +                                        uint16_t vendor, uint16_t devi=
d)
> >   {
> >       if (!qtest_has_machine("virt")) {
> >           g_test_skip("virt machine not available");
> >           return false;
> >       }
> >
> > -    state->qts =3D qtest_init("-machine virt,acpi=3Doff "
> > -                            "-cpu max -smp 1 -m 512 -net none "
> > -                            "-device riscv-iommu-pci "
> > -                            "-device iommu-testdev");
> > +    state->qts =3D qtest_initf("-machine virt,acpi=3Doff "
> > +                             "-cpu max -smp 1 -m 512 -net none "
> > +                             "-device riscv-iommu-pci -device %s",
> device);
> >
> >       qpci_init_generic(&state->gbus, state->qts, NULL, false);
> >       riscv_config_qpci_bus(&state->gbus);
> > @@ -193,12 +205,20 @@ static bool
> riscv_iommu_test_setup(RiscvIommuTestState *state)
> >       state->iommu_dev =3D find_riscv_iommu_pci(&state->gbus,
> &state->iommu_base);
> >       g_assert(state->iommu_dev);
> >
> > -    state->testdev =3D find_iommu_testdev(&state->gbus,
> &state->testdev_bar);
> > +    state->testdev =3D find_test_device(&state->gbus, &state->testdev_=
bar,
> > +                                     vendor, devid);
> >       g_assert(state->testdev);
> >
> >       return true;
> >   }
> >
> > +static bool riscv_iommu_test_setup(RiscvIommuTestState *state)
> > +{
> > +    return riscv_iommu_test_setup_device(state, "iommu-testdev",
> > +                                        IOMMU_TESTDEV_VENDOR_ID,
> > +                                        IOMMU_TESTDEV_DEVICE_ID);
> > +}
> > +
> >   static void riscv_iommu_test_teardown(RiscvIommuTestState *state)
> >   {
> >       g_free(state->iommu_dev);
> > @@ -357,7 +377,7 @@ static void riscv_iommu_dbg_map_leaf(QTestState
> *qts, uint64_t l1_pa,
> >   }
> >
> >   static uint64_t riscv_iommu_dbg_translate(RiscvIommuTestState *state,
> > -                                         uint64_t iova)
> > +                                         uint64_t iova, bool nw)
> >   {
> >       uint64_t request;
> >
> > @@ -365,6 +385,9 @@ static uint64_t
> riscv_iommu_dbg_translate(RiscvIommuTestState *state,
> >                    state->iommu_base + RISCV_IOMMU_REG_TR_REQ_IOVA,
> iova);
> >       request =3D ((uint64_t)state->testdev->devfn << 40) |
> >                 RISCV_IOMMU_TR_REQ_CTL_GO_BUSY;
> > +    if (nw) {
> > +        request |=3D RISCV_IOMMU_TR_REQ_CTL_NW;
> > +    }
> >       qtest_writeq(state->qts,
> >                    state->iommu_base + RISCV_IOMMU_REG_TR_REQ_CTL,
> request);
> >
> > @@ -435,22 +458,188 @@ static void test_riscv_iommu_dbg(gconstpointer
> data)
> >        * choice to report the effective range returned by an uncached
> walk.
> >        * No DMA precedes these requests, and debug requests do not fill
> the IOTLB.
> >        */
> > -    response =3D riscv_iommu_dbg_translate(&state, iova);
> > +    response =3D riscv_iommu_dbg_translate(&state, iova, false);
> >       g_assert_cmphex(response, =3D=3D, cfg->expected_response);
> >
> >       if (page_size > DBG_PAGE_SIZE) {
> >           /* Check both ends as well as the interior of the reported
> range. */
> >           iova &=3D ~(page_size - 1);
> > -        response =3D riscv_iommu_dbg_translate(&state, iova);
> > +        response =3D riscv_iommu_dbg_translate(&state, iova, false);
> >           g_assert_cmphex(response, =3D=3D, cfg->expected_response);
> >           response =3D riscv_iommu_dbg_translate(&state,
> > -                                            iova + page_size -
> DBG_PAGE_SIZE);
> > +                                            iova + page_size -
> DBG_PAGE_SIZE,
> > +                                            false);
> >           g_assert_cmphex(response, =3D=3D, cfg->expected_response);
> >       }
> >
> >       riscv_iommu_test_teardown(&state);
> >   }
> >
> > +static void riscv_iommu_warm_iotlb(RiscvIommuTestState *state, uint64_=
t
> iova)
> > +{
> > +    QPCIDevice *edu =3D state->testdev;
> > +    QPCIBar bar =3D state->testdev_bar;
> > +    QTestState *qts =3D state->qts;
> > +    uint64_t base =3D state->iommu_base;
> > +    uint64_t urq_counter =3D base + RISCV_IOMMU_REG_IOHPMCTR(0);
> > +    uint64_t miss_counter =3D base + RISCV_IOMMU_REG_IOHPMCTR(1);
> > +
> > +    qtest_writeq(qts, base + RISCV_IOMMU_REG_IOHPMEVT(0),
> > +                 RISCV_IOMMU_HPMEVENT_URQ);
> > +    qtest_writeq(qts, base + RISCV_IOMMU_REG_IOHPMEVT(1),
> > +                 RISCV_IOMMU_HPMEVENT_TLB_MISS);
> > +    g_assert_cmpuint(qtest_readq(qts, urq_counter), =3D=3D, 0);
> > +    g_assert_cmpuint(qtest_readq(qts, miss_counter), =3D=3D, 0);
> > +    qpci_io_writeq(edu, bar, EDU_DMA_SRC, iova);
> > +    qpci_io_writeq(edu, bar, EDU_DMA_DST, EDU_DMA_BUFFER);
> > +    qpci_io_writeq(edu, bar, EDU_DMA_COUNT, DMA_LEN);
> > +
> > +    /* Both reads reach the IOMMU, and only the first misses the IOTLB=
.
> */
> > +    for (unsigned i =3D 0; i < 2; i++) {
> > +        qpci_io_writeq(edu, bar, EDU_DMA_CMD, EDU_DMA_START);
> > +        qtest_clock_step(qts, 100 * SCALE_MS);
> > +        g_assert_cmphex(qpci_io_readq(edu, bar, EDU_DMA_CMD), =3D=3D, =
0);
> > +        g_assert_cmpuint(qtest_readq(qts, urq_counter), =3D=3D, i + 1)=
;
> > +        g_assert_cmpuint(qtest_readq(qts, miss_counter), =3D=3D, 1);
> > +    }
> > +}
> > +
> > +static void riscv_iommu_dbg_msi_map(QTestState *qts, QRIOMMUTransMode
> mode,
> > +                                    uint64_t iova, uint64_t gpa)
> > +{
> > +    uint64_t g_root =3D QRIOMMU_SPACE_OFFS + QRIOMMU_G_IOHGATP;
> > +    uint64_t g_l1 =3D g_root + 4 * DBG_PAGE_SIZE;
> > +    uint64_t dma_spa =3D DBG_TRANSLATED_PA + DBG_SUPERPAGE_SIZE;
> > +
> > +    /* Keep the next-level table outside the 16 KiB Sv39x4 root. */
> > +    qtest_memset(qts, g_root, 0, 4 * DBG_PAGE_SIZE);
> > +    qtest_memset(qts, g_l1, 0, DBG_PAGE_SIZE);
> > +    qtest_writeq(qts, g_root, ((g_l1 >> 12) << 10) | BIT_ULL(0));
> > +
> > +    /* Ordinary DMA reads can populate the IOTLB through the G-stage
> leaf. */
> > +    riscv_iommu_dbg_map_leaf(qts, g_l1, 0, gpa, dma_spa,
> DBG_SUPERPAGE_SIZE);
> > +
> > +    if (mode =3D=3D QRIOMMU_TM_NESTED) {
> > +        uint64_t s_root =3D QRIOMMU_SPACE_OFFS + QRIOMMU_IOHGATP;
> > +        uint64_t s_l1 =3D QRIOMMU_SPACE_OFFS + QRIOMMU_L0_PTE_VAL;
> > +        uint64_t s_pte =3D s_root + (((iova >> 30) & 0x1ff) *
> sizeof(uint64_t));
> > +
> > +        /* Let the IOMMU fetch the S-stage tables through the G-stage.
> */
> > +        riscv_iommu_dbg_map_leaf(qts, g_l1, 0, 0, QRIOMMU_SPACE_OFFS,
> > +                                 DBG_SUPERPAGE_SIZE);
> > +        qtest_memset(qts, s_root, 0, DBG_PAGE_SIZE);
> > +        qtest_memset(qts, s_l1, 0, DBG_PAGE_SIZE);
> > +        qtest_writeq(qts, s_pte, ((QRIOMMU_L0_PTE_VAL >> 12) << 10) |
> > +                     BIT_ULL(0));
> > +        riscv_iommu_dbg_map_leaf(qts, s_l1, 0, iova, gpa,
> > +                                 DBG_SUPERPAGE_SIZE);
> > +    }
> > +}
> > +
> > +static void run_riscv_iommu_dbg_msi(QRIOMMUTransMode mode, bool
> warm_iotlb)
> > +{
> > +    RiscvIommuTestState state =3D { 0 };
> > +    const uint64_t msi_pt =3D DBG_TRANSLATED_PA + DBG_PAGE_SIZE;
> > +    const uint64_t mrif =3D msi_pt + DBG_PAGE_SIZE;
> > +    const uint64_t notice =3D mrif + DBG_PAGE_SIZE;
> > +    const uint64_t fq =3D QRIOMMU_SPACE_OFFS + QRIOMMU_FQ_BASE_ADDR;
> > +    const uint64_t gpa =3D DBG_NESTED_GPA;
> > +    const uint32_t basic_sentinel =3D 0x12345678;
> > +    uint64_t iova =3D mode =3D=3D QRIOMMU_TM_G_STAGE_ONLY ?
> > +                    gpa : QRIOMMU_IOVA & ~(DBG_SUPERPAGE_SIZE - 1);
> > +    uint64_t dc, cap, msiptp, pte, fqt;
> > +    uint8_t mrif_before[512] =3D { 0 };
> > +    uint8_t mrif_after[sizeof(mrif_before)];
> > +    QTestState *qts;
> > +
> > +    if (warm_iotlb) {
> > +        if (!qtest_has_device("edu")) {
> > +            g_test_skip("EDU device not available");
> > +            return;
> > +        }
> > +        if (!riscv_iommu_test_setup_device(&state,
> > +
> "edu,dma_mask=3D0xffffffffffffffff",
> > +                                          EDU_VENDOR_ID,
> EDU_DEVICE_ID)) {
> > +            return;
> > +        }
> > +    } else if (!riscv_iommu_test_setup(&state)) {
> > +        return;
> > +    }
> > +
> > +    qts =3D state.qts;
> > +    fqt =3D state.iommu_base + RISCV_IOMMU_REG_FQT;
> > +    cap =3D riscv_iommu_check(qts, state.iommu_base, mode);
> > +    g_assert(cap & RISCV_IOMMU_CAP_MSI_MRIF);
> > +    qriommu_build_translation(qts, mode, state.testdev->devfn);
> > +    riscv_iommu_dbg_msi_map(qts, mode, iova, gpa);
> > +
> > +    /* GPA bit 12 selects either a Basic or an MRIF interrupt file. */
> > +    dc =3D QRIOMMU_SPACE_OFFS + QRIOMMU_DC_BASE +
> > +         state.testdev->devfn * sizeof(struct riscv_iommu_dc);
> > +    msiptp =3D ((uint64_t)RISCV_IOMMU_DC_MSIPTP_MODE_FLAT << 60) |
> > +             (msi_pt >> 12);
> > +    qtest_writeq(qts, dc + offsetof(struct riscv_iommu_dc, msiptp),
> msiptp);
> > +    qtest_writeq(qts, dc + offsetof(struct riscv_iommu_dc,
> msi_addr_mask), 1);
> > +    qtest_writeq(qts, dc + offsetof(struct riscv_iommu_dc,
> msi_addr_pattern),
> > +                 gpa >> 12);
> > +
> > +    pte =3D ((DBG_TRANSLATED_PA >> 12) << 10) |
> > +          (RISCV_IOMMU_MSI_PTE_M_BASIC << 1) | RISCV_IOMMU_MSI_PTE_V;
> > +    qtest_writeq(qts, msi_pt, pte);
> > +    pte =3D ((mrif >> 9) << 7) |
> > +          (RISCV_IOMMU_MSI_PTE_M_MRIF << 1) | RISCV_IOMMU_MSI_PTE_V;
> > +    qtest_writeq(qts, msi_pt + 16, pte);
> > +    qtest_writeq(qts, msi_pt + 24, ((notice >> 12) << 10) | 1);
> > +    qtest_memwrite(qts, mrif, mrif_before, sizeof(mrif_before));
> > +    qtest_writel(qts, DBG_TRANSLATED_PA, basic_sentinel);
> > +    qtest_writel(qts, notice, 0);
> > +    qriommu_program_regs(qts, state.iommu_base);
> > +
> > +    if (warm_iotlb) {
> > +        g_assert(cap & RISCV_IOMMU_CAP_HPM);
> > +        riscv_iommu_warm_iotlb(&state, iova + DBG_PAGE_SIZE);
> > +        g_assert_cmpuint(qtest_readl(qts, fqt), =3D=3D, 0);
> > +    }
> > +
> > +    for (unsigned nw =3D 0; nw < 2; nw++) {
> > +        struct riscv_iommu_fq_record record;
> > +        uint64_t rec =3D fq + nw * QRIOMMU_FQ_ENTRY_SIZE;
> > +        uint64_t response;
> > +
> > +        response =3D riscv_iommu_dbg_translate(&state, iova +
> DBG_PAGE_SIZE, nw);
> > +        g_assert(response & RISCV_IOMMU_TR_RESPONSE_FAULT);
> > +        /* The PPN is unspecified on failure. Read CAUSE from the
> queue. */
> > +        g_assert_cmpuint(qtest_readl(qts, fqt), =3D=3D, nw + 1);
> > +        /* The model currently writes fault records in host byte order=
.
> */
> > +        qtest_memread(qts, rec, &record, sizeof(record));
> > +        g_assert_cmpuint(record.hdr & RISCV_IOMMU_FQ_HDR_CAUSE, =3D=3D=
,
> > +                         RISCV_IOMMU_FQ_CAUSE_TTYPE_BLOCKED);
> > +        g_assert_cmphex(record.hdr & RISCV_IOMMU_FQ_HDR_DID, =3D=3D,
> > +                         (uint64_t)state.testdev->devfn << 40);
> > +        g_assert_cmphex(record.iotval, =3D=3D, iova + DBG_PAGE_SIZE);
> > +
> > +        response =3D riscv_iommu_dbg_translate(&state, iova, nw);
> > +        g_assert_cmphex(response, =3D=3D, (DBG_TRANSLATED_PA >> 12) <<=
 10);
> > +        g_assert_cmpuint(qtest_readl(qts, fqt), =3D=3D, nw + 1);
> > +    }
> > +    qtest_memread(qts, mrif, mrif_after, sizeof(mrif_after));
> > +    g_assert_cmpmem(mrif_after, sizeof(mrif_after),
> > +                    mrif_before, sizeof(mrif_before));
> > +    g_assert_cmphex(qtest_readl(qts, DBG_TRANSLATED_PA), =3D=3D,
> basic_sentinel);
> > +    g_assert_cmphex(qtest_readl(qts, notice), =3D=3D, 0);
> > +    riscv_iommu_test_teardown(&state);
> > +}
> > +
> > +static void test_riscv_iommu_dbg_msi(gconstpointer data)
> > +{
> > +    run_riscv_iommu_dbg_msi(GPOINTER_TO_UINT(data), false);
> > +}
> > +
> > +static void test_riscv_iommu_dbg_msi_cached(void)
> > +{
> > +    run_riscv_iommu_dbg_msi(QRIOMMU_TM_NESTED, true);
> > +}
> > +
> >   int main(int argc, char **argv)
> >   {
> >       g_test_init(&argc, &argv, NULL);
> > @@ -462,6 +651,14 @@ int main(int argc, char **argv)
> >                      test_riscv_iommu_g_stage_only);
> >       qtest_add_func("/iommu-testdev/translation/ns-nested",
> >                      test_riscv_iommu_nested);
> > +    qtest_add_data_func("/iommu-testdev/debug/msi-g-stage",
> > +                        GUINT_TO_POINTER(QRIOMMU_TM_G_STAGE_ONLY),
> > +                        test_riscv_iommu_dbg_msi);
> > +    qtest_add_data_func("/iommu-testdev/debug/msi-nested",
> > +                        GUINT_TO_POINTER(QRIOMMU_TM_NESTED),
> > +                        test_riscv_iommu_dbg_msi);
> > +    qtest_add_func("/edu/debug/msi-nested-cached",
> > +                   test_riscv_iommu_dbg_msi_cached);
> >       for (unsigned i =3D 0; i < G_N_ELEMENTS(debug_tests); i++) {
> >           g_autofree char *path =3D
> g_strdup_printf("/iommu-testdev/debug/%s",
> >                                                  debug_tests[i].name);
>
>

--0000000000006e91fb06631a9566
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p>Hi Daniel,</p><p>Thanks for the review!</p><p>I&#39;ll =
rebase the series on top of riscv-to-apply.next and resend it as v2, keepin=
g your Reviewed-by tags.</p><p>Thanks,<br>Zephyr</p></div><br><div class=3D=
"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">O=
n Fri, Dec 18, 2026 at 9:26=E2=80=AFPM Daniel Henrique Barboza &lt;<a href=
=3D"mailto:daniel.barboza@oss.qualcomm.com">daniel.barboza@oss.qualcomm.com=
</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:=
0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">=
<br>
<br>
On 12/17/2026 12:50 AM, Zephyr Li wrote:<br>
&gt; Register-based debug translation requests do not correctly handle<br>
&gt; addresses matching virtual interrupt files.<br>
&gt; <br>
&gt; According to the RISC-V IOMMU specification, debug translation must<br=
>
&gt; return the translated physical page number for valid Basic MSI PTEs<br=
>
&gt; and report transaction type disallowed (cause 260) for valid MRIF MSI<=
br>
&gt; PTEs.<br>
&gt; <br>
&gt; Reuse the MSI PTE fetching helper to resolve debug translations<br>
&gt; without delivering an interrupt. Bypass the IOTLB lookup for debug<br>
&gt; requests when MSI address translation is enabled, as cached DMA<br>
&gt; translations lack the GPA needed for MSI address matching.<br>
&gt; <br>
&gt; Add qtest coverage for G-stage-only and nested translation modes, both=
<br>
&gt; NW settings, and debug requests following DMA reads that populate the<=
br>
&gt; IOTLB. Verify that debug translation does not modify the MRIF or<br>
&gt; deliver an MSI.<br>
&gt; <br>
&gt; Fixes: a7aa525b93c3 (&quot;hw/riscv/riscv-iommu: add DBG support&quot;=
)<br>
&gt; Resolves: <a href=3D"https://gitlab.com/qemu-project/qemu/-/issues/357=
1" rel=3D"noreferrer" target=3D"_blank">https://gitlab.com/qemu-project/qem=
u/-/issues/3571</a><br>
&gt; Signed-off-by: Zephyr Li &lt;<a href=3D"mailto:fritchleybohrer@gmail.c=
om" target=3D"_blank">fritchleybohrer@gmail.com</a>&gt;<br>
&gt; ---<br>
<br>
Reviewed-by: Daniel Henrique Barboza &lt;<a href=3D"mailto:daniel.barboza@o=
ss.qualcomm.com" target=3D"_blank">daniel.barboza@oss.qualcomm.com</a>&gt;<=
br>
<br>
<br>
ps: the patch applied with a conflict in iommu-riscv-test.c in this branch:=
<br>
<br>
<a href=3D"https://github.com/alistair23/qemu" rel=3D"noreferrer" target=3D=
"_blank">https://github.com/alistair23/qemu</a>, branch riscv-to-apply.next=
<br>
<br>
It was a trivial conflict.=C2=A0 I believe Alistair queued another IOMMU pa=
tch you<br>
sent previously and that file has additional changes.<br>
<br>
If you could rebase these patches on top of that branch, and re-send the pa=
tches<br>
as v2, that would be great.=C2=A0 Keep my r-bs after the rebase too.<br>
<br>
<br>
Thanks,<br>
Daniel<br>
<br>
<br>
<br>
&gt;=C2=A0 =C2=A0hw/riscv/riscv-iommu.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 79 +++++++----<br>
&gt;=C2=A0 =C2=A0tests/qtest/iommu-riscv-test.c | 233 +++++++++++++++++++++=
+++++++++---<br>
&gt;=C2=A0 =C2=A02 files changed, 269 insertions(+), 43 deletions(-)<br>
&gt; <br>
&gt; diff --git a/hw/riscv/riscv-iommu.c b/hw/riscv/riscv-iommu.c<br>
&gt; index df5e491..473c509 100644<br>
&gt; --- a/hw/riscv/riscv-iommu.c<br>
&gt; +++ b/hw/riscv/riscv-iommu.c<br>
&gt; @@ -276,10 +276,11 @@ static hwaddr riscv_iommu_napot_page_mask(hwaddr=
 ppn, hwaddr addr, hwaddr *out)<br>
&gt;=C2=A0 =C2=A0 * @s=C2=A0 =C2=A0 =C2=A0 =C2=A0 : IOMMU Device State<br>
&gt;=C2=A0 =C2=A0 * @ctx=C2=A0 =C2=A0 =C2=A0 : Translation context for devi=
ce id and process address space id.<br>
&gt;=C2=A0 =C2=A0 * @iotlb=C2=A0 =C2=A0 : translation data: physical addres=
s and access mode.<br>
&gt; + * @debug=C2=A0 =C2=A0 : register-based debug translation request.<br=
>
&gt;=C2=A0 =C2=A0 * @return=C2=A0 =C2=A0: success or fault cause code.<br>
&gt;=C2=A0 =C2=A0 */<br>
&gt;=C2=A0 =C2=A0static int riscv_iommu_spa_fetch(RISCVIOMMUState *s, RISCV=
IOMMUContext *ctx,<br>
&gt; -=C2=A0 =C2=A0 IOMMUTLBEntry *iotlb)<br>
&gt; +=C2=A0 =C2=A0 IOMMUTLBEntry *iotlb, bool debug)<br>
&gt;=C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0IOMMUAccessFlags trans_perm =3D IOMMU_NONE;<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0dma_addr_t addr, base;<br>
&gt; @@ -314,17 +315,10 @@ static int riscv_iommu_spa_fetch(RISCVIOMMUState=
 *s, RISCVIOMMUContext *ctx,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0en_g =3D gatp !=3D RISCV_IOMMU_DC_IOHGATP_MO=
DE_BARE;<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0/*<br>
&gt; -=C2=A0 =C2=A0 =C2=A0* Early check for MSI address match when IOVA =3D=
=3D GPA.<br>
&gt; -=C2=A0 =C2=A0 =C2=A0* Note that the (!en_s) condition means that the =
MSI<br>
&gt; -=C2=A0 =C2=A0 =C2=A0* page table may only be used when guest pages ar=
e<br>
&gt; -=C2=A0 =C2=A0 =C2=A0* mapped using the g-stage page table, whether si=
ngle-<br>
&gt; -=C2=A0 =C2=A0 =C2=A0* or two-stage paging is enabled. It&#39;s unavoi=
dable though,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0* because the spec mandates that we do a first-st=
age<br>
&gt; -=C2=A0 =C2=A0 =C2=A0* translation before we check the MSI page table,=
 which<br>
&gt; -=C2=A0 =C2=A0 =C2=A0* means we can&#39;t do an early MSI check unless=
 we have<br>
&gt; -=C2=A0 =C2=A0 =C2=A0* strictly !en_s.<br>
&gt; +=C2=A0 =C2=A0 =C2=A0* When first-stage translation is Bare, the IOVA =
is already the GPA.<br>
&gt; +=C2=A0 =C2=A0 =C2=A0* Otherwise check for an MSI match after the firs=
t-stage walk.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
&gt; -=C2=A0 =C2=A0 if (!en_s &amp;&amp; (req_perm &amp; IOMMU_WO) &amp;&am=
p;<br>
&gt; +=C2=A0 =C2=A0 if (!en_s &amp;&amp; (debug || (req_perm &amp; IOMMU_WO=
)) &amp;&amp;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0riscv_iommu_msi_check(s, ctx, =
iotlb-&gt;iova)) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0iotlb-&gt;target_as =3D &amp;s=
-&gt;trap_as;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0iotlb-&gt;translated_addr =3D =
iotlb-&gt;iova;<br>
&gt; @@ -553,9 +547,9 @@ static int riscv_iommu_spa_fetch(RISCVIOMMUState *=
s, RISCVIOMMUContext *ctx,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0iotlb-&gt;transl=
ated_addr =3D base;<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Check MSI GPA=
 address match */<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (pass =3D=3D S_STAGE &am=
p;&amp; (req_perm &amp; IOMMU_WO) &amp;&amp;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (pass =3D=3D S_STAGE &am=
p;&amp; (debug || (req_perm &amp; IOMMU_WO)) &amp;&amp;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ri=
scv_iommu_msi_check(s, ctx, base)) {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Trap MSI w=
rites and return GPA address. */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Return the=
 GPA for MSI writes and debug requests. */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0io=
tlb-&gt;target_as =3D &amp;s-&gt;trap_as;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0io=
tlb-&gt;addr_mask =3D ~TARGET_PAGE_MASK;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0re=
turn 0;<br>
&gt; @@ -720,6 +714,30 @@ static MemTxResult riscv_iommu_msi_pte_fetch(RISC=
VIOMMUState *s,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0return MEMTX_OK;<br>
&gt;=C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt; +/* Resolve a virtual interrupt file for a register-based debug reques=
t. */<br>
&gt; +static int riscv_iommu_msi_debug(RISCVIOMMUState *s,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0RISCVIOMMUContext *ctx, IO=
MMUTLBEntry *iotlb)<br>
&gt; +{<br>
&gt; +=C2=A0 =C2=A0 uint64_t gpa =3D iotlb-&gt;translated_addr;<br>
&gt; +=C2=A0 =C2=A0 uint64_t pte[2];<br>
&gt; +=C2=A0 =C2=A0 int cause;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 if (riscv_iommu_msi_pte_fetch(s, ctx, gpa, pte, &amp;ca=
use) !=3D MEMTX_OK) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 return cause;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 if (get_field(pte[0], RISCV_IOMMU_MSI_PTE_M) =3D=3D<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 RISCV_IOMMU_MSI_PTE_M_MRIF) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 return RISCV_IOMMU_FQ_CAUSE_TTYPE_BLOCKED=
;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 iotlb-&gt;target_as =3D s-&gt;target_as;<br>
&gt; +=C2=A0 =C2=A0 iotlb-&gt;translated_addr =3D<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 PPN_PHYS(get_field(pte[0], RISCV_IOMMU_MS=
I_PTE_PPN)) |<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 (gpa &amp; ~TARGET_PAGE_MASK);<br>
&gt; +=C2=A0 =C2=A0 return 0;<br>
&gt; +}<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0/* Redirect MSI write for given GPA. */<br>
&gt;=C2=A0 =C2=A0static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *=
s,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0RISCVIOMMUContext *ctx, uint64_t gpa, uint64=
_t data,<br>
&gt; @@ -1746,11 +1764,12 @@ static RISCVIOMMUTransTag riscv_iommu_get_tran=
stag(RISCVIOMMUContext *ctx)<br>
&gt;=C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0static int riscv_iommu_translate(RISCVIOMMUState *s, RISCV=
IOMMUContext *ctx,<br>
&gt; -=C2=A0 =C2=A0 IOMMUTLBEntry *iotlb, bool enable_cache)<br>
&gt; +=C2=A0 =C2=A0 IOMMUTLBEntry *iotlb, bool debug)<br>
&gt;=C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0RISCVIOMMUTransTag transtag =3D riscv_iommu_=
get_transtag(ctx);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0RISCVIOMMUEntry *iot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0IOMMUAccessFlags perm =3D IOMMU_NONE;<br>
&gt; +=C2=A0 =C2=A0 bool enable_cache =3D !debug &amp;&amp; s-&gt;iot_limit=
 &gt; 0;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0bool enable_pid;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0bool enable_pri;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0hwaddr phys =3D 0;<br>
&gt; @@ -1773,13 +1792,20 @@ static int riscv_iommu_translate(RISCVIOMMUSta=
te *s, RISCVIOMMUContext *ctx,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt; -=C2=A0 =C2=A0 qemu_mutex_lock(&amp;s-&gt;iot_lock);<br>
&gt; -=C2=A0 =C2=A0 iot =3D riscv_iommu_iot_lookup(ctx, s-&gt;iot_cache, io=
tlb-&gt;iova, transtag);<br>
&gt; -=C2=A0 =C2=A0 if (iot) {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 perm =3D iot-&gt;perm;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 phys =3D iot-&gt;phys;<br>
&gt; +=C2=A0 =C2=A0 /*<br>
&gt; +=C2=A0 =C2=A0 =C2=A0* Cached DMA translations lack the GPA needed to =
identify a virtual<br>
&gt; +=C2=A0 =C2=A0 =C2=A0* interrupt file. Walk again for debug requests w=
ith MSI translation.<br>
&gt; +=C2=A0 =C2=A0 =C2=A0*/<br>
&gt; +=C2=A0 =C2=A0 if (!debug || get_field(ctx-&gt;msiptp, RISCV_IOMMU_DC_=
MSIPTP_MODE) !=3D<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 RISCV_=
IOMMU_DC_MSIPTP_MODE_FLAT) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu_mutex_lock(&amp;s-&gt;iot_lock);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 iot =3D riscv_iommu_iot_lookup(ctx, s-&gt=
;iot_cache, iotlb-&gt;iova, transtag);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (iot) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 perm =3D iot-&gt;perm;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phys =3D iot-&gt;phys;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu_mutex_unlock(&amp;s-&gt;iot_lock);<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; -=C2=A0 =C2=A0 qemu_mutex_unlock(&amp;s-&gt;iot_lock);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0if (perm !=3D IOMMU_NONE) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0iotlb-&gt;translated_addr =3D =
PPN_PHYS(phys);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0iotlb-&gt;addr_mask =3D ~TARGE=
T_PAGE_MASK;<br>
&gt; @@ -1791,10 +1817,14 @@ static int riscv_iommu_translate(RISCVIOMMUSta=
te *s, RISCVIOMMUContext *ctx,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0riscv_iommu_hpm_incr_ctr(s, ctx, RISCV_IOMMU=
_HPMEVENT_TLB_MISS);<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Translate using device directory / page t=
able information. */<br>
&gt; -=C2=A0 =C2=A0 fault =3D riscv_iommu_spa_fetch(s, ctx, iotlb);<br>
&gt; +=C2=A0 =C2=A0 fault =3D riscv_iommu_spa_fetch(s, ctx, iotlb, debug);<=
br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!fault &amp;&amp; iotlb-&gt;target_as =
=3D=3D &amp;s-&gt;trap_as) {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Do not cache trapped MSI translations =
*/<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Keep trapped MSI translations out of t=
he IOTLB. */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (debug) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Resolve the MSI PTE with=
out delivering an MSI. */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fault =3D riscv_iommu_msi_d=
ebug(s, ctx, iotlb);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto done;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt; @@ -2285,7 +2315,7 @@ static void riscv_iommu_process_dbg(RISCVIOMMUSt=
ate *s)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.addr_mask =3D ~=
0,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.target_as =3D N=
ULL,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0};<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 int fault =3D riscv_iommu_translate(s, ct=
x, &amp;iotlb, false);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 int fault =3D riscv_iommu_translate(s, ct=
x, &amp;iotlb, true);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (fault) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0iova =3D RISCV_I=
OMMU_TR_RESPONSE_FAULT | (((uint64_t) fault) &lt;&lt; 10);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0} else {<br>
&gt; @@ -2945,8 +2975,7 @@ static IOMMUTLBEntry riscv_iommu_memory_region_t=
ranslate(<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Translation disabled or inv=
alid. */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0iotlb.addr_mask =3D 0;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0iotlb.perm =3D IOMMU_NONE;<br>
&gt; -=C2=A0 =C2=A0 } else if (riscv_iommu_translate(as-&gt;iommu, ctx, &am=
p;iotlb,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0as-&gt;iommu=
-&gt;iot_limit &gt; 0)) {<br>
&gt; +=C2=A0 =C2=A0 } else if (riscv_iommu_translate(as-&gt;iommu, ctx, &am=
p;iotlb, false)) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Translation disabled or fau=
lt reported. */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0iotlb.addr_mask =3D 0;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0iotlb.perm =3D IOMMU_NONE;<br>
&gt; diff --git a/tests/qtest/iommu-riscv-test.c b/tests/qtest/iommu-riscv-=
test.c<br>
&gt; index 1cd753c..7c2e217 100644<br>
&gt; --- a/tests/qtest/iommu-riscv-test.c<br>
&gt; +++ b/tests/qtest/iommu-riscv-test.c<br>
&gt; @@ -1,8 +1,8 @@<br>
&gt;=C2=A0 =C2=A0/*<br>
&gt; - * QTest testcase for RISC-V IOMMU with iommu-testdev<br>
&gt; + * QTest cases for the RISC-V IOMMU<br>
&gt;=C2=A0 =C2=A0 *<br>
&gt; - * This QTest file is used to test the RISC-V IOMMU with iommu-testde=
v so that<br>
&gt; - * we can test RISC-V IOMMU without any guest kernel or firmware.<br>
&gt; + * Use iommu-testdev and EDU to test translation without guest firmwa=
re or a<br>
&gt; + * guest kernel.<br>
&gt;=C2=A0 =C2=A0 *<br>
&gt;=C2=A0 =C2=A0 * Copyright (c) 2026 Chao Liu &lt;<a href=3D"mailto:chao.=
liu.zevorn@gmail.com" target=3D"_blank">chao.liu.zevorn@gmail.com</a>&gt;<b=
r>
&gt;=C2=A0 =C2=A0 *<br>
&gt; @@ -10,6 +10,7 @@<br>
&gt;=C2=A0 =C2=A0 */<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0#include &quot;qemu/osdep.h&quot;<br>
&gt; +#include &quot;qemu/timer.h&quot;<br>
&gt;=C2=A0 =C2=A0#include &quot;libqos/generic-pcihost.h&quot;<br>
&gt;=C2=A0 =C2=A0#include &quot;hw/pci/pci_regs.h&quot;<br>
&gt;=C2=A0 =C2=A0#include &quot;hw/misc/iommu-testdev.h&quot;<br>
&gt; @@ -25,6 +26,16 @@<br>
&gt;=C2=A0 =C2=A0#define DBG_TRANSLATED_PA=C2=A0 =C2=A0 =C2=A0 =C2=A00x9000=
0000ull<br>
&gt;=C2=A0 =C2=A0#define DBG_NESTED_GPA=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0=
x200000ull<br>
&gt;=C2=A0 =C2=A0<br>
&gt; +/* EDU PCI identification and DMA registers. */<br>
&gt; +#define EDU_VENDOR_ID=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x1234<br>
&gt; +#define EDU_DEVICE_ID=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x11e8<br>
&gt; +#define EDU_DMA_SRC=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x80<br>
&gt; +#define EDU_DMA_DST=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x88<br>
&gt; +#define EDU_DMA_COUNT=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x90<br>
&gt; +#define EDU_DMA_CMD=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x98<br>
&gt; +#define EDU_DMA_START=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 1<br>
&gt; +#define EDU_DMA_BUFFER=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x40000<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0/* RISC-V virt machine PCI configuration */<br>
&gt;=C2=A0 =C2=A0#define RISCV_GPEX_PIO_BASE=C2=A0 =C2=A0 =C2=A0 =C2=A0 0x3=
000000<br>
&gt;=C2=A0 =C2=A0#define RISCV_BUS_PIO_LIMIT=C2=A0 =C2=A0 =C2=A0 =C2=A0 0x1=
0000<br>
&gt; @@ -157,15 +168,15 @@ static QPCIDevice *find_riscv_iommu_pci(QGeneric=
PCIBus *gbus,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0return iommu_dev;<br>
&gt;=C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt; -static QPCIDevice *find_iommu_testdev(QGenericPCIBus *gbus, QPCIBar *=
bar)<br>
&gt; +static QPCIDevice *find_test_device(QGenericPCIBus *gbus, QPCIBar *ba=
r,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0uint16_t vendor, ui=
nt16_t device)<br>
&gt;=C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0QPCIDevice *dev =3D NULL;<br>
&gt;=C2=A0 =C2=A0<br>
&gt; -=C2=A0 =C2=A0 g_test_message(&quot;Searching for iommu-testdev (vendo=
r=3D0x%04x, device=3D0x%04x)&quot;,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
IOMMU_TESTDEV_VENDOR_ID, IOMMU_TESTDEV_DEVICE_ID);<br>
&gt; +=C2=A0 =C2=A0 g_test_message(&quot;Searching for PCI device (vendor=
=3D0x%04x, device=3D0x%04x)&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
vendor, device);<br>
&gt;=C2=A0 =C2=A0<br>
&gt; -=C2=A0 =C2=A0 qpci_device_foreach(&amp;gbus-&gt;bus, IOMMU_TESTDEV_VE=
NDOR_ID,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 IOMMU_TESTDEV_DEVICE_ID, save_fn, &amp;dev);<br>
&gt; +=C2=A0 =C2=A0 qpci_device_foreach(&amp;gbus-&gt;bus, vendor, device, =
save_fn, &amp;dev);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0g_assert(dev);<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0qpci_device_enable(dev);<br>
&gt; @@ -175,17 +186,18 @@ static QPCIDevice *find_iommu_testdev(QGenericPC=
IBus *gbus, QPCIBar *bar)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0return dev;<br>
&gt;=C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt; -static bool riscv_iommu_test_setup(RiscvIommuTestState *state)<br>
&gt; +static bool riscv_iommu_test_setup_device(RiscvIommuTestState *state,=
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cons=
t char *device,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 uint=
16_t vendor, uint16_t devid)<br>
&gt;=C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!qtest_has_machine(&quot;virt&quot;)) {<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0g_test_skip(&quot;virt machine=
 not available&quot;);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return false;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt; -=C2=A0 =C2=A0 state-&gt;qts =3D qtest_init(&quot;-machine virt,acpi=
=3Doff &quot;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;-cpu max -smp 1 -m 512 -net none &quot;<=
br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;-device riscv-iommu-pci &quot;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;-device iommu-testdev&quot;);<br>
&gt; +=C2=A0 =C2=A0 state-&gt;qts =3D qtest_initf(&quot;-machine virt,acpi=
=3Doff &quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;-cpu max -smp 1 -m 512 -net none &=
quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;-device riscv-iommu-pci -device %s=
&quot;, device);<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0qpci_init_generic(&amp;state-&gt;gbus, state=
-&gt;qts, NULL, false);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0riscv_config_qpci_bus(&amp;state-&gt;gbus);<=
br>
&gt; @@ -193,12 +205,20 @@ static bool riscv_iommu_test_setup(RiscvIommuTes=
tState *state)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0state-&gt;iommu_dev =3D find_riscv_iommu_pci=
(&amp;state-&gt;gbus, &amp;state-&gt;iommu_base);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0g_assert(state-&gt;iommu_dev);<br>
&gt;=C2=A0 =C2=A0<br>
&gt; -=C2=A0 =C2=A0 state-&gt;testdev =3D find_iommu_testdev(&amp;state-&gt=
;gbus, &amp;state-&gt;testdev_bar);<br>
&gt; +=C2=A0 =C2=A0 state-&gt;testdev =3D find_test_device(&amp;state-&gt;g=
bus, &amp;state-&gt;testdev_bar,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0vendor, devi=
d);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0g_assert(state-&gt;testdev);<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0return true;<br>
&gt;=C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt; +static bool riscv_iommu_test_setup(RiscvIommuTestState *state)<br>
&gt; +{<br>
&gt; +=C2=A0 =C2=A0 return riscv_iommu_test_setup_device(state, &quot;iommu=
-testdev&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 IOMM=
U_TESTDEV_VENDOR_ID,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 IOMM=
U_TESTDEV_DEVICE_ID);<br>
&gt; +}<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0static void riscv_iommu_test_teardown(RiscvIommuTestState =
*state)<br>
&gt;=C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0g_free(state-&gt;iommu_dev);<br>
&gt; @@ -357,7 +377,7 @@ static void riscv_iommu_dbg_map_leaf(QTestState *q=
ts, uint64_t l1_pa,<br>
&gt;=C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0static uint64_t riscv_iommu_dbg_translate(RiscvIommuTestSt=
ate *state,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0uint64_t iova)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0uint64_t iova, bool nw)<br>
&gt;=C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0uint64_t request;<br>
&gt;=C2=A0 =C2=A0<br>
&gt; @@ -365,6 +385,9 @@ static uint64_t riscv_iommu_dbg_translate(RiscvIom=
muTestState *state,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 s=
tate-&gt;iommu_base + RISCV_IOMMU_REG_TR_REQ_IOVA, iova);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0request =3D ((uint64_t)state-&gt;testdev-&gt=
;devfn &lt;&lt; 40) |<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0RISCV_IOM=
MU_TR_REQ_CTL_GO_BUSY;<br>
&gt; +=C2=A0 =C2=A0 if (nw) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 request |=3D RISCV_IOMMU_TR_REQ_CTL_NW;<b=
r>
&gt; +=C2=A0 =C2=A0 }<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0qtest_writeq(state-&gt;qts,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 s=
tate-&gt;iommu_base + RISCV_IOMMU_REG_TR_REQ_CTL, request);<br>
&gt;=C2=A0 =C2=A0<br>
&gt; @@ -435,22 +458,188 @@ static void test_riscv_iommu_dbg(gconstpointer =
data)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 * choice to report the effective range retu=
rned by an uncached walk.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 * No DMA precedes these requests, and debug=
 requests do not fill the IOTLB.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
&gt; -=C2=A0 =C2=A0 response =3D riscv_iommu_dbg_translate(&amp;state, iova=
);<br>
&gt; +=C2=A0 =C2=A0 response =3D riscv_iommu_dbg_translate(&amp;state, iova=
, false);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0g_assert_cmphex(response, =3D=3D, cfg-&gt;ex=
pected_response);<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0if (page_size &gt; DBG_PAGE_SIZE) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Check both ends as well as =
the interior of the reported range. */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0iova &amp;=3D ~(page_size - 1)=
;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 response =3D riscv_iommu_dbg_translate(&a=
mp;state, iova);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 response =3D riscv_iommu_dbg_translate(&a=
mp;state, iova, false);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0g_assert_cmphex(response, =3D=
=3D, cfg-&gt;expected_response);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0response =3D riscv_iommu_dbg_t=
ranslate(&amp;state,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 iova + page_size - DBG_PAGE_SIZE);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 iova + page_size - DBG_PAGE_SIZE,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 false);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0g_assert_cmphex(response, =3D=
=3D, cfg-&gt;expected_response);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0riscv_iommu_test_teardown(&amp;state);<br>
&gt;=C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt; +static void riscv_iommu_warm_iotlb(RiscvIommuTestState *state, uint64=
_t iova)<br>
&gt; +{<br>
&gt; +=C2=A0 =C2=A0 QPCIDevice *edu =3D state-&gt;testdev;<br>
&gt; +=C2=A0 =C2=A0 QPCIBar bar =3D state-&gt;testdev_bar;<br>
&gt; +=C2=A0 =C2=A0 QTestState *qts =3D state-&gt;qts;<br>
&gt; +=C2=A0 =C2=A0 uint64_t base =3D state-&gt;iommu_base;<br>
&gt; +=C2=A0 =C2=A0 uint64_t urq_counter =3D base + RISCV_IOMMU_REG_IOHPMCT=
R(0);<br>
&gt; +=C2=A0 =C2=A0 uint64_t miss_counter =3D base + RISCV_IOMMU_REG_IOHPMC=
TR(1);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 qtest_writeq(qts, base + RISCV_IOMMU_REG_IOHPMEVT(0),<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0RISCV_I=
OMMU_HPMEVENT_URQ);<br>
&gt; +=C2=A0 =C2=A0 qtest_writeq(qts, base + RISCV_IOMMU_REG_IOHPMEVT(1),<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0RISCV_I=
OMMU_HPMEVENT_TLB_MISS);<br>
&gt; +=C2=A0 =C2=A0 g_assert_cmpuint(qtest_readq(qts, urq_counter), =3D=3D,=
 0);<br>
&gt; +=C2=A0 =C2=A0 g_assert_cmpuint(qtest_readq(qts, miss_counter), =3D=3D=
, 0);<br>
&gt; +=C2=A0 =C2=A0 qpci_io_writeq(edu, bar, EDU_DMA_SRC, iova);<br>
&gt; +=C2=A0 =C2=A0 qpci_io_writeq(edu, bar, EDU_DMA_DST, EDU_DMA_BUFFER);<=
br>
&gt; +=C2=A0 =C2=A0 qpci_io_writeq(edu, bar, EDU_DMA_COUNT, DMA_LEN);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 /* Both reads reach the IOMMU, and only the first misse=
s the IOTLB. */<br>
&gt; +=C2=A0 =C2=A0 for (unsigned i =3D 0; i &lt; 2; i++) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qpci_io_writeq(edu, bar, EDU_DMA_CMD, EDU=
_DMA_START);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qtest_clock_step(qts, 100 * SCALE_MS);<br=
>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 g_assert_cmphex(qpci_io_readq(edu, bar, E=
DU_DMA_CMD), =3D=3D, 0);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 g_assert_cmpuint(qtest_readq(qts, urq_cou=
nter), =3D=3D, i + 1);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 g_assert_cmpuint(qtest_readq(qts, miss_co=
unter), =3D=3D, 1);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +}<br>
&gt; +<br>
&gt; +static void riscv_iommu_dbg_msi_map(QTestState *qts, QRIOMMUTransMode=
 mode,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 uint64_t iova, uin=
t64_t gpa)<br>
&gt; +{<br>
&gt; +=C2=A0 =C2=A0 uint64_t g_root =3D QRIOMMU_SPACE_OFFS + QRIOMMU_G_IOHG=
ATP;<br>
&gt; +=C2=A0 =C2=A0 uint64_t g_l1 =3D g_root + 4 * DBG_PAGE_SIZE;<br>
&gt; +=C2=A0 =C2=A0 uint64_t dma_spa =3D DBG_TRANSLATED_PA + DBG_SUPERPAGE_=
SIZE;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 /* Keep the next-level table outside the 16 KiB Sv39x4 =
root. */<br>
&gt; +=C2=A0 =C2=A0 qtest_memset(qts, g_root, 0, 4 * DBG_PAGE_SIZE);<br>
&gt; +=C2=A0 =C2=A0 qtest_memset(qts, g_l1, 0, DBG_PAGE_SIZE);<br>
&gt; +=C2=A0 =C2=A0 qtest_writeq(qts, g_root, ((g_l1 &gt;&gt; 12) &lt;&lt; =
10) | BIT_ULL(0));<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 /* Ordinary DMA reads can populate the IOTLB through th=
e G-stage leaf. */<br>
&gt; +=C2=A0 =C2=A0 riscv_iommu_dbg_map_leaf(qts, g_l1, 0, gpa, dma_spa, DB=
G_SUPERPAGE_SIZE);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 if (mode =3D=3D QRIOMMU_TM_NESTED) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 uint64_t s_root =3D QRIOMMU_SPACE_OFFS + =
QRIOMMU_IOHGATP;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 uint64_t s_l1 =3D QRIOMMU_SPACE_OFFS + QR=
IOMMU_L0_PTE_VAL;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 uint64_t s_pte =3D s_root + (((iova &gt;&=
gt; 30) &amp; 0x1ff) * sizeof(uint64_t));<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Let the IOMMU fetch the S-stage tables=
 through the G-stage. */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 riscv_iommu_dbg_map_leaf(qts, g_l1, 0, 0,=
 QRIOMMU_SPACE_OFFS,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0DBG_SUPERPAGE_SIZE);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qtest_memset(qts, s_root, 0, DBG_PAGE_SIZ=
E);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qtest_memset(qts, s_l1, 0, DBG_PAGE_SIZE)=
;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qtest_writeq(qts, s_pte, ((QRIOMMU_L0_PTE=
_VAL &gt;&gt; 12) &lt;&lt; 10) |<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0BIT_ULL(0));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 riscv_iommu_dbg_map_leaf(qts, s_l1, 0, io=
va, gpa,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0DBG_SUPERPAGE_SIZE);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +}<br>
&gt; +<br>
&gt; +static void run_riscv_iommu_dbg_msi(QRIOMMUTransMode mode, bool warm_=
iotlb)<br>
&gt; +{<br>
&gt; +=C2=A0 =C2=A0 RiscvIommuTestState state =3D { 0 };<br>
&gt; +=C2=A0 =C2=A0 const uint64_t msi_pt =3D DBG_TRANSLATED_PA + DBG_PAGE_=
SIZE;<br>
&gt; +=C2=A0 =C2=A0 const uint64_t mrif =3D msi_pt + DBG_PAGE_SIZE;<br>
&gt; +=C2=A0 =C2=A0 const uint64_t notice =3D mrif + DBG_PAGE_SIZE;<br>
&gt; +=C2=A0 =C2=A0 const uint64_t fq =3D QRIOMMU_SPACE_OFFS + QRIOMMU_FQ_B=
ASE_ADDR;<br>
&gt; +=C2=A0 =C2=A0 const uint64_t gpa =3D DBG_NESTED_GPA;<br>
&gt; +=C2=A0 =C2=A0 const uint32_t basic_sentinel =3D 0x12345678;<br>
&gt; +=C2=A0 =C2=A0 uint64_t iova =3D mode =3D=3D QRIOMMU_TM_G_STAGE_ONLY ?=
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 gpa : QRIOMMU_IOVA &amp; ~(DBG_SUPERPAGE_SIZE - 1);<br>
&gt; +=C2=A0 =C2=A0 uint64_t dc, cap, msiptp, pte, fqt;<br>
&gt; +=C2=A0 =C2=A0 uint8_t mrif_before[512] =3D { 0 };<br>
&gt; +=C2=A0 =C2=A0 uint8_t mrif_after[sizeof(mrif_before)];<br>
&gt; +=C2=A0 =C2=A0 QTestState *qts;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 if (warm_iotlb) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!qtest_has_device(&quot;edu&quot;)) {=
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 g_test_skip(&quot;EDU devic=
e not available&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!riscv_iommu_test_setup_device(&amp;s=
tate,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;edu,dma_mask=3D0xffffffffffffffff&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 EDU_VENDOR_ID, EDU_DEVICE_ID)) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 =C2=A0 } else if (!riscv_iommu_test_setup(&amp;state)) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 return;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 qts =3D state.qts;<br>
&gt; +=C2=A0 =C2=A0 fqt =3D state.iommu_base + RISCV_IOMMU_REG_FQT;<br>
&gt; +=C2=A0 =C2=A0 cap =3D riscv_iommu_check(qts, state.iommu_base, mode);=
<br>
&gt; +=C2=A0 =C2=A0 g_assert(cap &amp; RISCV_IOMMU_CAP_MSI_MRIF);<br>
&gt; +=C2=A0 =C2=A0 qriommu_build_translation(qts, mode, state.testdev-&gt;=
devfn);<br>
&gt; +=C2=A0 =C2=A0 riscv_iommu_dbg_msi_map(qts, mode, iova, gpa);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 /* GPA bit 12 selects either a Basic or an MRIF interru=
pt file. */<br>
&gt; +=C2=A0 =C2=A0 dc =3D QRIOMMU_SPACE_OFFS + QRIOMMU_DC_BASE +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0state.testdev-&gt;devfn * sizeof(st=
ruct riscv_iommu_dc);<br>
&gt; +=C2=A0 =C2=A0 msiptp =3D ((uint64_t)RISCV_IOMMU_DC_MSIPTP_MODE_FLAT &=
lt;&lt; 60) |<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(msi_pt &gt;&gt; 12);=
<br>
&gt; +=C2=A0 =C2=A0 qtest_writeq(qts, dc + offsetof(struct riscv_iommu_dc, =
msiptp), msiptp);<br>
&gt; +=C2=A0 =C2=A0 qtest_writeq(qts, dc + offsetof(struct riscv_iommu_dc, =
msi_addr_mask), 1);<br>
&gt; +=C2=A0 =C2=A0 qtest_writeq(qts, dc + offsetof(struct riscv_iommu_dc, =
msi_addr_pattern),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0gpa &gt=
;&gt; 12);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 pte =3D ((DBG_TRANSLATED_PA &gt;&gt; 12) &lt;&lt; 10) |=
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (RISCV_IOMMU_MSI_PTE_M_BASIC &lt;&=
lt; 1) | RISCV_IOMMU_MSI_PTE_V;<br>
&gt; +=C2=A0 =C2=A0 qtest_writeq(qts, msi_pt, pte);<br>
&gt; +=C2=A0 =C2=A0 pte =3D ((mrif &gt;&gt; 9) &lt;&lt; 7) |<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (RISCV_IOMMU_MSI_PTE_M_MRIF &lt;&l=
t; 1) | RISCV_IOMMU_MSI_PTE_V;<br>
&gt; +=C2=A0 =C2=A0 qtest_writeq(qts, msi_pt + 16, pte);<br>
&gt; +=C2=A0 =C2=A0 qtest_writeq(qts, msi_pt + 24, ((notice &gt;&gt; 12) &l=
t;&lt; 10) | 1);<br>
&gt; +=C2=A0 =C2=A0 qtest_memwrite(qts, mrif, mrif_before, sizeof(mrif_befo=
re));<br>
&gt; +=C2=A0 =C2=A0 qtest_writel(qts, DBG_TRANSLATED_PA, basic_sentinel);<b=
r>
&gt; +=C2=A0 =C2=A0 qtest_writel(qts, notice, 0);<br>
&gt; +=C2=A0 =C2=A0 qriommu_program_regs(qts, state.iommu_base);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 if (warm_iotlb) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 g_assert(cap &amp; RISCV_IOMMU_CAP_HPM);<=
br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 riscv_iommu_warm_iotlb(&amp;state, iova +=
 DBG_PAGE_SIZE);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 g_assert_cmpuint(qtest_readl(qts, fqt), =
=3D=3D, 0);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 for (unsigned nw =3D 0; nw &lt; 2; nw++) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct riscv_iommu_fq_record record;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 uint64_t rec =3D fq + nw * QRIOMMU_FQ_ENT=
RY_SIZE;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 uint64_t response;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 response =3D riscv_iommu_dbg_translate(&a=
mp;state, iova + DBG_PAGE_SIZE, nw);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 g_assert(response &amp; RISCV_IOMMU_TR_RE=
SPONSE_FAULT);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* The PPN is unspecified on failure. Rea=
d CAUSE from the queue. */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 g_assert_cmpuint(qtest_readl(qts, fqt), =
=3D=3D, nw + 1);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* The model currently writes fault recor=
ds in host byte order. */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 qtest_memread(qts, rec, &amp;record, size=
of(record));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 g_assert_cmpuint(record.hdr &amp; RISCV_I=
OMMU_FQ_HDR_CAUSE, =3D=3D,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0RISCV_IOMMU_FQ_CAUSE_TTYPE_BLOCKED);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 g_assert_cmphex(record.hdr &amp; RISCV_IO=
MMU_FQ_HDR_DID, =3D=3D,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0(uint64_t)state.testdev-&gt;devfn &lt;&lt; 40);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 g_assert_cmphex(record.iotval, =3D=3D, io=
va + DBG_PAGE_SIZE);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 response =3D riscv_iommu_dbg_translate(&a=
mp;state, iova, nw);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 g_assert_cmphex(response, =3D=3D, (DBG_TR=
ANSLATED_PA &gt;&gt; 12) &lt;&lt; 10);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 g_assert_cmpuint(qtest_readl(qts, fqt), =
=3D=3D, nw + 1);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 =C2=A0 qtest_memread(qts, mrif, mrif_after, sizeof(mrif_after)=
);<br>
&gt; +=C2=A0 =C2=A0 g_assert_cmpmem(mrif_after, sizeof(mrif_after),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 mrif_before, sizeof(mrif_before));<br>
&gt; +=C2=A0 =C2=A0 g_assert_cmphex(qtest_readl(qts, DBG_TRANSLATED_PA), =
=3D=3D, basic_sentinel);<br>
&gt; +=C2=A0 =C2=A0 g_assert_cmphex(qtest_readl(qts, notice), =3D=3D, 0);<b=
r>
&gt; +=C2=A0 =C2=A0 riscv_iommu_test_teardown(&amp;state);<br>
&gt; +}<br>
&gt; +<br>
&gt; +static void test_riscv_iommu_dbg_msi(gconstpointer data)<br>
&gt; +{<br>
&gt; +=C2=A0 =C2=A0 run_riscv_iommu_dbg_msi(GPOINTER_TO_UINT(data), false);=
<br>
&gt; +}<br>
&gt; +<br>
&gt; +static void test_riscv_iommu_dbg_msi_cached(void)<br>
&gt; +{<br>
&gt; +=C2=A0 =C2=A0 run_riscv_iommu_dbg_msi(QRIOMMU_TM_NESTED, true);<br>
&gt; +}<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0int main(int argc, char **argv)<br>
&gt;=C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0g_test_init(&amp;argc, &amp;argv, NULL);<br>
&gt; @@ -462,6 +651,14 @@ int main(int argc, char **argv)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 test_riscv_iommu_g_stage_only);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0qtest_add_func(&quot;/iommu-testdev/translat=
ion/ns-nested&quot;,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 test_riscv_iommu_nested);<br>
&gt; +=C2=A0 =C2=A0 qtest_add_data_func(&quot;/iommu-testdev/debug/msi-g-st=
age&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 GUINT_TO_POINTER(QRIOMMU_TM_G_STAGE_ONLY),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 test_riscv_iommu_dbg_msi);<br>
&gt; +=C2=A0 =C2=A0 qtest_add_data_func(&quot;/iommu-testdev/debug/msi-nest=
ed&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 GUINT_TO_POINTER(QRIOMMU_TM_NESTED),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 test_riscv_iommu_dbg_msi);<br>
&gt; +=C2=A0 =C2=A0 qtest_add_func(&quot;/edu/debug/msi-nested-cached&quot;=
,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
test_riscv_iommu_dbg_msi_cached);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0for (unsigned i =3D 0; i &lt; G_N_ELEMENTS(d=
ebug_tests); i++) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0g_autofree char *path =3D g_st=
rdup_printf(&quot;/iommu-testdev/debug/%s&quot;,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 debug_tests[i].name);<br>
<br>
</blockquote></div>

--0000000000006e91fb06631a9566--

