Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4969E606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oZLiFdlg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdJFTRz5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7sh-00033M-Vi; Thu, 03 Dec 2026 09:33:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunil.laxminarasimha@oss.qualcomm.com>)
 id 1xZ7sL-00031x-CZ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 09:33:43 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunil.laxminarasimha@oss.qualcomm.com>)
 id 1xZ7sE-0006RD-Rg
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 09:33:29 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3EBO9P1619953
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 14:33:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=lZxJk7frQ1a98fviJrQYNhiiJ784EyqFEhSRlo/1XRw=; b=oZ
 LiFdlgYECtcpln6Wzs99Vn1Vp1VnhUP3p9GqP4QTlFdh9NolajayUFXADnOr3JPZ
 41EOrceL1H+U0bOVUcI+WClH2PeXBkBgu7DjU5DDG52iCA22wNbnzLrDWiDKsHJe
 Q96IGJIvJXV+SgDdEmDP8MuHDtUW39mobSg6jsRAisMOuHmg2oH9w+gvAioDpW5D
 QMRgEi/g+PdldcoXwQdVxEEKbCiEHT+hcStvkhRxvkmH+Ry77r03/DAm68L8bgmh
 bZoNzteQyFENMvhFtefA7Ed+l+lgSJCfJP/X6O9A/oXL/ARDdNBvLsw+daQgKde8
 UQNMSaYJyYzTmrf6/UbQ==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdu08d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 14:33:18 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id
 956f58d0204a3-67dcb5f084cso26970610d50.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 06:33:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796308397; cv=none;
 d=google.com; s=arc-20260327;
 b=iwKy1iReHR5sfAYIU6vW/gji5lj6ElcpBnwJ2id8djUmo+ow451ZMS7x3Hx/1DUDDY
 KHxgQnuRo/AQos/ujAOldtsnvsukM1AZC/SQsPU6p+2407uZ6Y+CfQMaYAgiQ2VOCWPq
 zINNpASGOrF9F6EVap+1z0gGqrnQtqIuXD5dgdWYvttqJ5KzUzcH4VKpaNDmIy7dBNNb
 OX1kqMk0m/4iupyknWzHJHeKPhbdmZ3n1iG2zEocDgHxPe98HaniynTA8NqxtPQ4yLVW
 w3oW8LbESLRlu9oP8NT8u+ZtNkFtavVYyvFeL1r9xPGVz7GInYISoG/OLmtX3mfRnNdi
 /UsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=lZxJk7frQ1a98fviJrQYNhiiJ784EyqFEhSRlo/1XRw=;
 fh=MQBeXJt+SAwlFeTriVreVcgiXZILg6pxl9RJx9HpWaw=;
 b=ICRtZo0s6kE4NFFYn29tMl5cw607Alm2RyB5Z2lnE8LkHg6PY8k9HccNBiafrOMNIU
 eis6SWEvPpTZ6A+lBNBLlevsv7QjnMCarMCHCM3qdHgMjdsITRbKqBV47SLSHwkFPvm3
 InGPOiLv+5KzIr9OXmBpa+iS+7YYS/89AIa/yYqn2jfqr6dBabD67gS2yoEzcNvI+e1P
 0WXnCie87Wu4ka8WZf/vg5Sk4wuYMGmcyx/kz6o5Wyc6YRJq/hjuza2U4FuE1qYt6Qop
 gH8bo8pJMnL/pRhIIm/VuaPcubV/aMJOm8U2fw769mpAO8N8Pyb1ovM1bcqm1rdc0I9/
 GUMQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796308397; x=1796913197; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=lZxJk7frQ1a98fviJrQYNhiiJ784EyqFEhSRlo/1XRw=;
 b=DdJFTRz5+Xi7Ydbny32nv3lt8uHP9uq0xTXQK5Es7AJ6bNzNKP+O1fGvgc2PduvHLe
 MKv1khkqCcSNZfjdq4G6oFZrlCyT8hjWH/zZUQd+9BmMktM8mV3YVLZsEhKsU4TTGoln
 rIO7VhgPQt2hEU4Eb7REYVEqV1tnLvHE/q0NG6P0Mx0Ovvuw3bpGudtkGiOPiPJduIg6
 PrH1sG8/B5dbgCNy3a1xrDUJZnpPgigmovjlXDRybrX+Q5Ta99q9twTQt0dbdtztamiz
 e/CndwGWNothSqQ46gOUGtZ3YUqXlpLVZr+8pExEJ8UdYRVU5H3sk3/JFRZn1jt5ofHh
 y4Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796308397; x=1796913197;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lZxJk7frQ1a98fviJrQYNhiiJ784EyqFEhSRlo/1XRw=;
 b=Iwg3j9edFy2Mquj1c8v4TLc84n76pOBmIqnSmoYlwuRctcYDzZ0zSjl2xUUbGMMn3x
 TqmPXA1XQeptnMHoPSsrr5K8HbQpSBebz6bJTGkcg/W7eecFXzltP3iSNIW3kyA93xTD
 6sQQ7fiHTSfklvcQ5EvI3i07kdkwBTGa2fJnVTzm5JGVt+5tBrDUTdkjTe9EzhLcRV6N
 NDJPbay0LS1uKaDCEhMc3EwHpvw+FSl1lZ1pK2sEY+t0fSTy+3kxN8Yz0LAck/tJEscb
 Z+jr+KtLmFTb086iAuLDMc+G3SSQntCLXzj5KWWoFyoui8BkL8SkCsbGWnvD5a8z4Jjz
 YLPQ==
X-Gm-Message-State: APuU4Z+XDm1wse9ehOslsATRdfraXycB63EWth1Sm9dEsRUzeej3L9eZ
 +hXRmtb4qZcFKCQ3oSMVh/zEeO6ouwOFAaWMe7xx0CSVDKooVekZVRj8ijQNxBOtbyvbHdibOqu
 Agb8vVJkuSYNPR/wRwN7xYOigsNeZAHcL4fGzfbbyjkPdE04mJ8FzWY3V6mDiNLLR+4/r/ksTyo
 HgbL6jvcSddcIu9jGU86N7hCjcFUNHd9xC
X-Gm-Gg: AZFdTZc4+LnJbR4NTMN6+3VCmXD7Bl7uOm10am6D93WJzqT5kf2dsox0iDBPby7sekA
 Ffls+3Nt24hIkSxMxLck0TKkxOcfhBloJw21Jn6Gh+4g5IPFTDJJ8T+G+NyAgwXG+BODvJbakCG
 BfV+/Bza7FBBn+xDt1EN5K7DK+o+Z0YK5cKwURwgaxNuu9ZlREKfzHfciHEQ==
X-Received: by 2002:a05:690e:400c:b0:67e:4603:e7c9 with SMTP id
 956f58d0204a3-67e4603edcfmr11199002d50.74.1796308397424; 
 Thu, 03 Dec 2026 06:33:17 -0800 (PST)
X-Received: by 2002:a05:690e:400c:b0:67e:4603:e7c9 with SMTP id
 956f58d0204a3-67e4603edcfmr11198989d50.74.1796308396889; Thu, 03 Dec 2026
 06:33:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261015064957.4076464-1-sunilvl@oss.qualcomm.com>
 <20261015064957.4076464-3-sunilvl@oss.qualcomm.com> <awzyiiVpRvw92PJt@thelio>
In-Reply-To: <awzyiiVpRvw92PJt@thelio>
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 20:03:05 +0530
X-Gm-Features: Aa3M54r8BRvwVqtXIT5-Irc1PwDca0WnByWnvlY8ObpW9EshDhYwDBfof_wW5Wc
Message-ID: <CAB19ukH98kVAzPWnVJTH=MT8TPXLGnfDDGPbem1-99QJR9jAWA@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] hw/riscv/virt: Add ACPI PPTT table
To: Drew Fustini <fustini@kernel.org>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>,
 Sia Jee Heng <jeeheng.sia@starfivetech.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: sWGHLcTFwILtsWl04u-MaQYdqZDDyyeN
X-Proofpoint-GUID: sWGHLcTFwILtsWl04u-MaQYdqZDDyyeN
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b117dae cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Bq6zwJu1AAAA:8
 a=QGs316aN6dwDMrRK9cwA:9 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
 a=KQ6X2bKhxX7Fj2iT9C4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX9NvZxBUS2L3k
 rTlt48u8Bl1wb21lYVyeyWNlfEWVIuVBHUPN0xrNmMrXi2wYqAJqsog1XHVnO0OteYCOp+5SS/m
 EFPb+W1boCFFFVvKtx1TkiattnkDXmY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX80gc+k74SRIh
 S1dPITzW/Jkwz9MNGPl3N0vm+6y5CWB/EYoam3FNRUngmKe8oIB3wRjqI1qS8AQH9PqnrhMRRVt
 jHaHUPksSolHDr/bw4nPByi3e432vVnsF3zjGxyrSEFYRFRr2V5C8caRc0IEp4SfOBEU8zjNXP/
 knxxjzKxY3aG4tHbEMizzLpIk65oeYZWliQLIRXdMUpmnxQOquMMyXoPgub/nxzB+99cCKJp2Ep
 bk8fWc/6/raC1myZGv0Uoc/DyZtFE+kIsh9pakPLh1GhIe6kCTIK7YaaAnS45mV6uqmfmllhsH2
 NYMvfr7eF2UjexbbN02E4G/mpeS7Lxc/djv3APndxf4DY+pKwdRhJf0E4q+BuNSy3UM03+zSBA4
 cosaQdpCoeoAfWPK9XvIbuEHRSkPAUXenYi9f+vVZdViSCz+Xkm6rzcBuoLp4g7e1T5ppqHfaZG
 zAibqXHpgth4vcwJpKw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=sunil.laxminarasimha@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -14
X-Spam_score: -1.5
X-Spam_bar: -
X-Spam_report: (-1.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_BL_SPAMCOP_NET=1.347, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Reply-To: sunilvl@oss.qualcomm.com
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 9:20=E2=80=AFAM Drew Fustini <fustini@kernel.org> w=
rote:
>
> On Thu, Oct 15, 2026 at 12:19:55PM +0530, Sunil V L wrote:
> > Generate the Processor Properties Topology Table (PPTT) for the RISC-V
> > virt machine.
> >
> > Describe the machine using separate L1 data and instruction caches plus
> > unified L2 and L3 caches, and enable the corresponding cache and cluste=
r
> > SMP properties.
> >
> > Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
> > Signed-off-by: Sia Jee Heng <jeeheng.sia@starfivetech.com>
> > ---
> >  hw/riscv/virt-acpi-build.c |  7 ++++++
> >  hw/riscv/virt.c            | 51 ++++++++++++++++++++++++++++++++++++++
> >  include/hw/riscv/virt.h    |  4 +++
> >  3 files changed, 62 insertions(+)
> [..]
> > diff --git a/include/hw/riscv/virt.h b/include/hw/riscv/virt.h
> > index e516898f9ad9..1e498a4f5f6e 100644
> > --- a/include/hw/riscv/virt.h
> > +++ b/include/hw/riscv/virt.h
> > @@ -121,10 +121,14 @@ enum {
> >  #define VIRT_PLIC_SIZE(__num_context) \
> >      (VIRT_PLIC_CONTEXT_BASE + (__num_context) * VIRT_PLIC_CONTEXT_STRI=
DE)
> >
> > +#define CPU_MAX_CACHES 16
> > +
> >  bool virt_is_acpi_enabled(RISCVVirtState *s);
> >  bool virt_is_iommu_sys_enabled(RISCVVirtState *s);
> >  void virt_acpi_setup(RISCVVirtState *vms);
> >
> > +unsigned int virt_get_caches(CPUCoreCaches *caches);
> > +
> >  /*
> >   * The virt machine physical address space used by some of the devices
> >   * namely ACLINT, PLIC, APLIC, and IMSIC depend on number of Sockets,
>
> This hunk no longer applies on riscv-to-apply.next. Do you plan to post
> a v3? My RQSC series [1] depends on this series.
>
> Thanks,
> Drew
>
> [1] https://lore.kernel.org/qemu-devel/20261113-riscv-rqsc-v2-0-34d47fa41=
41e@kernel.org/

Hi Drew,

Based on Alistair's feedback, I'm considering moving the cache
definitions to the CPU model rather than hardcoding them in the virt
machine. This would allow vendor-specific CPUs to define their own
cache structures. I hope Alistair is fine when such a vendor cpu is
used with the virt machine.

For the generic CPU, cache details would need to be hardcoded
explicitly during testing, avoiding hardcoded values upstream.

I will send v3 with this change and you can provide the feedback.

Thanks,
Sunil

