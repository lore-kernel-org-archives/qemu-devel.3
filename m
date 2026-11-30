Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79ED7606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTqmdodl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3Hq-0004Rt-Sx; Mon, 30 Nov 2026 10:27:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY3Hl-0004Oe-Nz
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:27:22 -0500
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY3Hj-0008WB-5u
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:27:21 -0500
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c5118deebcfso1594302866b.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 07:27:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052437; cv=none;
 d=google.com; s=arc-20260327;
 b=b9B5UiuyIdYurkz0GvYQWisHPCqzLUQF7MM2BYAFPBxE0kDfFT3WwpYeomz95CukbD
 rNaKmV3ExLbBeZB745RZ9HkBLcbJFgudZMFNXJr+vumDUq8q8r8Wg74NN49m+8xxjnl6
 Fwjqo4y1r0az4yQGS8wnlBMcyKh/f0IbzIHhFIgLJxQrfpgByCpPUn/AsFwAAptNFBX1
 MYy3Wq4AwyB34J0OoV7nSRGRMqU7nDfXeMRjnYgeIRIzZhCwx0C+/Vl3zbaI1Dk8cRhZ
 QiUEuCFW4o+g3cgbKWbqCJgwoTVIBfl0stG70opIgRlm+TdxFxXD8HxxuA7O6DXi4h4P
 Uimw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=yOcaV12ZJDjI1YHFREys5tL43y/0tPqzPhci2xQ3U6g=;
 fh=szdMIJLLlgy3QUOjbBxuD2nnSSPzkHPxPAK8AkpOlmY=;
 b=LIFyS+51eQ8mmgFlSd6Kv5xYLNyrHO8+RIrrLcckM1MW2eDsFYKbABblheeoJdIDwn
 UnutWB/5Ts4qtwAEtA+MK1XISpv1C3DaNhGAw480kt5ev8Wb0oYOpxghgTkfBg4z6Utk
 W3/C3CbLA8hLRqZYiaqCFhqYb8D5fTGHEKKx3xxOU9zUAVFEYA008G5JY22oGE0MSe3u
 IKoT1O6PltICEOiFHJ0JHAZeL5GkvB/LqXrVYRNtNTfkYkEab21Fi2qILI0lKsLi7CVr
 2hmheMWLiAkpcq3q9B81PlVypGUQMRjs7SqldMvt/dLoh5EfShkzdytygJC24Dln4Eeg
 nz5g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796052437; x=1796657237; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yOcaV12ZJDjI1YHFREys5tL43y/0tPqzPhci2xQ3U6g=;
 b=YTqmdodlRHIqFlZxMN9kegnwHlQDNL76lpArSx0fwxnpWOeMUdATvH/zc6dCM2kayz
 B37bB1KoS8A5PgwTZkRwrvkFP7RDx9+LX4mcBNdqqVKz1+N3VcZx/somuy6x6mIgygYR
 eGyJYlU64AIJwXCiuhTG4DckzBWpoEELjUyqtrCHnANXMzMU2TB7e2ZfmxeviK58+S7U
 4Fc4nynD6XDfRllrnaQ0pqPyqwIpf8UfBbBULLybHWCFo+LCnsqXqi2eDskPZS/u9ZAP
 GDz5Up4KBG0Yz5sx8Fh250hlIcws8VT+KUTYgqNCYpbrrqW6lar6wFEq0SIGGbqEIPXZ
 3FjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796052437; x=1796657237;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yOcaV12ZJDjI1YHFREys5tL43y/0tPqzPhci2xQ3U6g=;
 b=iIXllNH8yVFRq5+Y6ANKGAaj9/kqtUOHNJn+RSjYxtrfFpD1gYk/uLgANs/XQkNfGE
 Japtb0g2Opt8Gk8scG+1hMRqChUNqHAfGQuFCkYiongYlMxRj4rg4ysuDxHL+cKcX2QG
 TvK65ij8swaUL2i4KqgXIrwiN8qUcmwMmWBT/YGMl4dhJN4i2abEqZKXTSFODwPIKUDf
 aSCSlQ1/T3hj3RZhXUW1twrMDa+XvGY/ZnFmdhK8+94PdT5aTChPqrixlfoUKNp69I/+
 TDjsJsWfdbplhkdvpRP9X3R0OazUuWPCtStpzxEJOmLwowXTHYD3Ng9p6IFEsw4xrRhC
 QvIA==
X-Gm-Message-State: APuU4Z/d4iRnLbBFdstIq0/2UArMj/UN2wu8a3yLb+ZSrEFQp9XyLHMs
 r9oru+DWxz/4rKJWUitCHdbMzYJioRjJs6oC0bhCbIaBTSvyssljgv551TcrQkt3jr6KG7GJtkd
 pRKVucvabBCvd/cIBJGlyDgkCxa7G+sk=
X-Gm-Gg: AZFdTZcEkZ3eav2X0Fam1T6HPkx8wxm/5PhBWa6z0D5U+1u6LiEtmgrCbtA8UcpgrVz
 4LWyWn+Uo9Y5Ou3ApfuDudW0aTjW6IHpuixMsWdUH4M+IlWAbK4oU5GaHzSyrxntuwbLr5KUHF+
 YRhCi1mFDhuTa45cF9vNNjXZf8vh/NswZUnngsfP9iaihCW4DNuO52jXcZ6QGq+eIuXte8WrRPH
 IUjrLlmvT7HWE75oVDVxIJcsE0FDMrApJhyUBi5r4bwlZwY+wV3RyyIqycR2PhgoXdOe1x7X8VY
 zhBFBKoSXx6UN5Jepgy1ngmsjwQgu41sVaUoP8yP7leVrZ0OsYfVY1HKXXTGfcSBXgAM8Egvd/I
 CMc8gQn/iXs7p9l5LfgluOJWk1qnpdosAqZ6E6B9wn4famjpsswEceFSHgG9ocFUXoMn8XAxE6c
 Cd5T4C/hsHhw==
X-Received: by 2002:a17:907:6091:b0:c51:51f7:c9e3 with SMTP id
 a640c23a62f3a-c5151f7fd77mr2304515266b.34.1796052436690; Mon, 30 Nov 2026
 07:27:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ppc-resettable-v1-0-dc9f7fe881e4@gmail.com>
 <882a09bc-e39b-deee-53d2-6298dc0fcb87@eik.bme.hu>
In-Reply-To: <882a09bc-e39b-deee-53d2-6298dc0fcb87@eik.bme.hu>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 09:27:04 -0600
X-Gm-Features: Aa3M54rx_yBDKuOq1pJgHB86U0H537mg4-0nuXqGmwTr-TkNbJyQ-NrfgseKnZU
Message-ID: <CAHDi9tp9OzVfsZ=cLM-=zN1v+LUyDY-gBPOWs5ObNAwk-ykxuw@mail.gmail.com>
Subject: Re: [PATCH 0/8] hw/ppc: Convert remaining PPC devices to Resettable
 interface
To: BALATON Zoltan <balaton@eik.bme.hu>
Cc: qemu-devel@nongnu.org, Nicholas Piggin <npiggin@gmail.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Amit Machhiwal <amachhiw@linux.ibm.com>, 
 Peter Maydell <peter.maydell@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62d;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x62d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zoltan,

In docs/devel/reset.rst ("Converting devices to Resettable") and the
doc comment in include/hw/core/qdev.h, device_class_set_legacy_reset()
is explicitly marked as deprecated and intended only as a temporary
compatibility wrapper while migrating existing devices to
ResettableClass.

The goal of converting the remaining devices is to eventually drop
legacy_reset and do_legacy_reset() from DeviceClass once no callers
remain in the tree, leaving a single consistent reset mechanism across
all devices.

Regards,
Alejandro

El lun, 30 nov 2026 a la(s) 9:14=E2=80=AFa.m., BALATON Zoltan
(balaton@eik.bme.hu) escribi=C3=B3:
>
> On Mon, 30 Nov 2026, Oscar Alejandro S=C3=A1nchez Lucero wrote:
> > This series converts the remaining PowerPC device models in hw/ppc/
> > (pnv_psi, ppc4xx_devs, ppc4xx_sdram, ppce500_spin, spapr_cpu_core,
> > spapr_iommu, spapr_pci, and spapr_vio) from the deprecated
> > device_class_set_legacy_reset() to the three-phase ResettableClass
> > interface.
>
> How is this different than what do_legacy_reset does calling a single
> reset function at hold phase? While device_class_set_legacy_reset is
> called legacy it does not mean it's deprecated for simple devices which
> does not need multi-phase reset. Is there anything that this conversion i=
s
> needed for that cannot be done in do_legacy_reset keeping
> device_class_set_legacy_reset as a convenience function for devices that
> don't need multi-phase reset and avoid all this churn? If you're bothered
> by the name it could be renamed to device_class_set_simple_reset or
> device_class_set_reset_hold but that probably isn't worth the churn
> either.
>
> Regards,
> BALATON Zoltan
>
> > Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.c=
om>
> > ---
> > Oscar Alejandro S=C3=A1nchez Lucero (8):
> >      hw/ppc/pnv_psi: Convert to Resettable interface
> >      hw/ppc/ppc4xx_devs: Convert to Resettable interface
> >      hw/ppc/ppc4xx_sdram: Convert to Resettable interface
> >      hw/ppc/ppce500_spin: Convert to Resettable interface
> >      hw/ppc/spapr_cpu_core: Convert to Resettable interface
> >      hw/ppc/spapr_iommu: Convert to Resettable interface
> >      hw/ppc/spapr_pci: Convert to Resettable interface
> >      hw/ppc/spapr_vio: Convert to Resettable interface
> >
> > hw/ppc/pnv_psi.c        | 24 +++++++++++++++++-------
> > hw/ppc/ppc4xx_devs.c    | 27 +++++++++++++++++----------
> > hw/ppc/ppc4xx_sdram.c   | 17 +++++++++++------
> > hw/ppc/ppce500_spin.c   |  9 +++++----
> > hw/ppc/spapr_cpu_core.c | 13 ++++++++-----
> > hw/ppc/spapr_iommu.c    |  8 +++++---
> > hw/ppc/spapr_pci.c      | 14 ++++++++------
> > hw/ppc/spapr_vio.c      |  8 +++++---
> > 8 files changed, 76 insertions(+), 44 deletions(-)
> > ---
> > base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
> > change-id: 20261130-ppc-resettable-d073d385443e
> >
> > Best regards,
> > --
> > Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
> >
> >
> >

