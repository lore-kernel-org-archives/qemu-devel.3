Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2608C606A334
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZV662Ef
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZSwk-0002Q3-TC; Fri, 04 Dec 2026 08:03:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZSwW-0002O3-E9
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:03:17 -0500
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZSwT-0005x6-FO
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:03:16 -0500
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c5273da69b9so24574566b.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 05:03:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796389391; cv=none;
 d=google.com; s=arc-20260327;
 b=Z/PvdHHrUjKF7Ew7GSAJtPraPmIj/dV4gIxzn/lMybQHFE5LsGttbkKQfnsy44tj+H
 uKGLAte+/Z/MxtiiokseViQlaFuB33xjVkHvGNd9K3nJugJsRBegbxhwsPslR4jdDM56
 wYIsUmAGR3XNR6Yh4oZNPqtOJUe19gH/VqQf5o1sDWc4Ojd2kDVzDZotSo0a1oxFnLNi
 7Yo1V25f3kL2VWhGt7JRqBT58hTJTLCLoeUoBD/lDoMkWGqJxm4COj4OyoNGGKYmhm/G
 bz83GfaWvolnyWOUeyZizaACK45X3Af3orupOvYzHzjMN0BePgsW3FW6zGq9epYPcpf3
 X/NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ShhSuCLOAXlpnugqPr8hnNxOw7DgDZV6c3LUePVVW0o=;
 fh=4AiXJOFgFKRbRPXrW5vvz9/JWOA3sw1gwempvZE445o=;
 b=Yl32y6hL4jAIgkFtAP+3gv/AuD7lh3QIYQVE/RefN3BdwmW8MfHkE610J40RQ3AkWa
 I1Fny77nQpg96UQBwmwI1hBiCEzR1/H0Jl2R8ds+fW93pBnjutxcKKnh48AHrm01xxZG
 +Xv5nA+os5snyVWr1T4beVPS4yIHZDTEZWJRID65g4y1u0sppUZu2eGo0HvvTRJSLZWK
 1jnZ16bCTE0/G0U4dkDnDBy/oa1j/bAisAzUlvw6s94XHSU1X/k2zwPBqQ//3Ke4dusS
 mC32Ns5IxNPQpVshjD60EacFHTS+WeSv4DY/QlIQyxpAOtZ/dzVwOzpggYKhRlCOzxVc
 Eoyw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796389391; x=1796994191; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ShhSuCLOAXlpnugqPr8hnNxOw7DgDZV6c3LUePVVW0o=;
 b=MZV662EfK5JgXgXBGvw9J5LV2KSnhCBobTaQXSOcV5qBT7T/qM9aFZ9hEp5po1cfO5
 6N8UCm/zQHK7ZxvQVE8o03Aj6fDn11TFpuVwsGWQkCr/j3LrQDMU2hN0Y1rgoDv0Yn+L
 f/55pHIC13tQO8qjIT27ZTJNtcRFRt58GxnKoCDshe3ng5r3hP2I8fbN3brV0HmnEd2h
 bdnYLd9TOYAIi92mBla+QxnqOri61nOVGblZ7LPtlx9uxcKORYH1E1AIR4MC7QPAzmiT
 8nHRZneOEbjCA+Ymd0ZGtDiw3Fm+Q9iynkvdAyxOUyrZVHz20U7Tz+wp/IH61ToiEGdR
 0qEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389391; x=1796994191;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ShhSuCLOAXlpnugqPr8hnNxOw7DgDZV6c3LUePVVW0o=;
 b=i/2E2SKpzhlS49wssL8mSdQEMQGUgMvCFu3FaJ/W7UELkhzlwhT0QaQ1ZTf1rUb5ym
 kd1S3LgClL0ZZrWCBJNTfYYZra55NyMt+YiTgFyq/FL6DDCREZa9zUOCdVjQmf6RMeRW
 9Duc08ndueh4O3kKffie0U8aNwDr96RU1f9QhhKRu22Wc2M+w3BNUa3hskPf+DGnq3kw
 vCpk0HRv+o5nXgjb10CKLA8391WU1pGG6hch8rOY69lFtAUhdCnDv8OtaUfqNXkvqz0V
 kW0mlCVPhKYG4klieZ1/1KN1fp9nR7NnbTwhZwd+6X+WFm6Wjq4Ma0rB1XXy6gRWdzp5
 LBTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEBG/wI1b0DBd4KR807h3UZyu6Y8lT1dKaid3oZ7movon3bKTSMGRV3xtxyF35+TMLl15HgjX08c/W3@nongnu.org
X-Gm-Message-State: APuU4Z8zVLpEQzXEInN7C3NesroHo0GoQv8pOkdEsUASFr3mwVB3wB+Y
 rSzvByy4+WUXgMFI+X0LGF3YtX7/4AT10qqnubcMD+xHQIbBDOe0r0ijObGd51UlZTGc41TOkby
 xSy9Z8mA01sGfe5S8Mith9G8ncwDduH8=
X-Gm-Gg: AZFdTZe0GaEnC/ioeNeaSQfaOLKyd4DHZtxQp6i3jb4iHFROIAEiR/gpw/jbHwjsofS
 PeWnx7F0T6M7xTHqzblngKMAcd+QxQlr5W2W9ZcIJM1JkknZRc05oEI3neCbFVEpfwTk39glfxc
 INgo2eSfsTxAGlOk21cPsmIJrrPhMyZpWy/NhNDlj+QfV/VeRVXdWCgEkE2LJ1lDpYz1AOPQ1D7
 PtlMv/XlFiyO61ObLElu3z+QRhJ7/elGF5lCo9stRWWmR6ljvKCfDgCGVCLOr3hJaLOMMJolIo4
 bZAWI8pFtG+Hlc/6yLkCKT41kQcZWIi39MLyLOd3B68XqeqzbM8TqeoZCWD0SAB8cDDSbSHjsg/
 BZ/sykk6iRnjadFvAWClwVO8gexH8I0KHKfPig5PRnvZIv1vpfYbsWs4y+0Hm+26rN93jj87fks
 X367qlJpuxpQ==
X-Received: by 2002:a17:907:2d8e:b0:c2e:350b:7220 with SMTP id
 a640c23a62f3a-c52621cab0bmr135200066b.9.1796389390777; Fri, 04 Dec 2026
 05:03:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
 <axKllCZsUBNNq7Sm@redhat.com>
 <CAHDi9tosT_r8LT9zk6YLtn50-HJ4R_Ji42aQtnyFxkdYccfEGA@mail.gmail.com>
 <f14814c6-aa9e-46eb-b2a8-4028fa87f16b@oss.qualcomm.com>
In-Reply-To: <f14814c6-aa9e-46eb-b2a8-4028fa87f16b@oss.qualcomm.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 4 Dec 2026 07:02:57 -0600
X-Gm-Features: Aa3M54riQdraKYAaexa0Jyn-h-bQadLzcOOZYsVAWzUxaM9uTEiNHzPK7_6CdCk
Message-ID: <CAHDi9trAik=FKTchB+-27GoUGdV2AqKoeLPa8NJ2A8+6eo477A@mail.gmail.com>
Subject: Re: [PATCH 0/6] hw/misc: Convert Xilinx and PCI/generic devices to
 Resettable interface
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 qemu-devel@nongnu.org, Francisco Iglesias <francisco.iglesias@amd.com>, 
 Alistair Francis <alistair@alistair23.me>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Tao Tang <tangtao1634@phytium.com.cn>, "Michael S. Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x632.google.com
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

Sorry for the slight delay (I just set up a GitLab account for this!).
I have consolidated all the series already posted to the list onto a
single clean branch (`resettable-all`) on top of master:

  https://gitlab.com/AleSZLucero/qemu/-/tree/resettable-all

Please let me know if you prefer to keep this branch strictly to the
patches already sent on list, or if you would also like me to append the
remaining 14 dependent patches at the end of the same branch.

Best regards,
Alejandro

El vie, 4 dic 2026 a la(s) 6:08=E2=80=AFa.m., Philippe Mathieu-Daud=C3=A9
(philmd@oss.qualcomm.com) escribi=C3=B3:
>
> Hi Alejandro,
>
> On 4/12/26 12:59, Alejandro Lucero wrote:
> > Hi Daniel,
> >
> > Thank you for the review and feedback.
> >
> > I apologize for sending such a large volume of patches in a short windo=
w
> > without coordinating on the list before. I will hold off on sending the
> > remaining tail of dependent patches until the current patches are
> > processed. I understand if maintainers need time or prefer to leave
> > these for later. Whenever reviews come in, I will be around and happy t=
o
> > follow up, address feedback, or resend as needed.
> >
> > About how the patches were created: I did not use an unsupervised LLM
> > agent to generate or push commits. I used Python scripts and LLM
> > assistance to help analyze the tree and draft the boilerplate changes,
> > while inspecting each file individually to verify its QOM hierarchy,
> > parent reset behavior, internal reset call sites, and the phase
> > semantics (such as IOMMU exit phases, parent phase chaining, and soft
> > reset paths). Every patch was also built locally and verified with
> > scripts/checkpatch.pl before sending.
>
> Can you share the work on a single git branch? That would be simpler
> for maintainers than applying all the distinct (well separated) series.
>
> >
> > Thank you again for your time. Going forward, I will pace submissions
> > more slowly and discuss any cleanups on the list first.
> >
> > Best regards,
> > Alejandro
> >
> > El vie, 4 dic 2026 a la(s) 5:35=E2=80=AFa.m., Daniel P. Berrang=C3=A9
> > (berrange@redhat.com) escribi=C3=B3:
> >>
> >> I now count on the order of 460 patches sent in the space of a week,
> >> which of course matches the number of deviecs not using Resettable
> >> yet. None the less this is a huge volume to drop on the QEMU in such
> >> a timeframe.
> >>
> >> Please be aware that the most limited resource we have in the QEMU
> >> project is maintainer review time, and this cleanup is going to
> >> have a notable impact on that.
> >>
> >> If you're going to do such *giant* cleanups in a project, please
> >> communicate the intent before sending patches, to understand if
> >> the benefits of a cleanup are going to outweigh the review costs
> >> from the POV of maintainers.
> >>
> >> Finally, can you confirm *how* you have created these patches ?
> >>
> >> Did you do the conversions manually yourself, or use an automated
> >> tool like coccocinelle to do an automated deterministic conversion,
> >> or use an LLM agent to do a automated non-deterministic conversion ?
> >> Knowing the approach taken influences the level of attention that
> >> reviewers will need to put into the patches.
> >>
> >> On Fri, Dec 04, 2026 at 05:43:23AM +0000, Oscar Alejandro S=C3=A1nchez=
 Lucero wrote:
> >>> Convert Xilinx Versal/Zynq, PCI test/shared-memory, and LED devices i=
n
> >>> hw/misc/ from the deprecated device_class_set_legacy_reset() API to t=
he
> >>> three-phase Resettable interface by implementing the hold phase.
> >>>
> >>> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail=
.com>
> >>> ---
> >>> Oscar Alejandro S=C3=A1nchez Lucero (6):
> >>>        hw/misc/xlnx-versal-cfu: Convert to Resettable interface
> >>>        hw/misc/xlnx-zynq-ddrc: Convert to Resettable interface
> >>>        hw/misc/iommu-testdev: Convert to Resettable interface
> >>>        hw/misc/ivshmem-pci: Convert to Resettable interface
> >>>        hw/misc/led: Convert to Resettable interface
> >>>        hw/misc/pci-testdev: Convert to Resettable interface
> >>>
> >>>   hw/misc/iommu-testdev.c   | 7 ++++---
> >>>   hw/misc/ivshmem-pci.c     | 7 ++++---
> >>>   hw/misc/led.c             | 7 ++++---
> >>>   hw/misc/pci-testdev.c     | 7 ++++---
> >>>   hw/misc/xlnx-versal-cfu.c | 7 ++++---
> >>>   hw/misc/xlnx-zynq-ddrc.c  | 7 ++++---
> >>>   6 files changed, 24 insertions(+), 18 deletions(-)
> >>> ---
> >>> base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
> >>> change-id: 20261204-misc-resettable-xilinx-pci-8544f5b18208
> >>>
> >>> Best regards,
> >>> --
> >>> Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
> >>>
> >>>
> >>>
> >>
> >> With regards,
> >> Daniel
> >> --
> >> |: https://berrange.com       ~~        https://hachyderm.io/@berrange=
 :|
> >> |: https://libvirt.org          ~~          https://entangle-photo.org=
 :|
> >> |: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com=
 :|
> >>
> >
>

