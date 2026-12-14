Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3A0606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 19:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=juZkIFRP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FOPpPxfl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdC6b-0006ib-QM; Mon, 14 Dec 2026 14:53:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xdC6Z-0006i9-Rj
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 14:53:04 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xdC6X-0002OT-NS
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 14:53:03 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEJGAw02676985
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 19:52:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 pY82gOq7AZ38XnBEOktFpa2etgqjRhDI+wvK01wMGBE=; b=juZkIFRP27JIM0d3
 YqGftNIFJNyVOc4Zkj+t89g+XjUEufnLPsHXxnOfZpUN10hUUl1TVA8Vi4tHQgtp
 CzrmfPBUHPFr9g7sRRNP+1DQzmz6I2HJmTSxQRjsgB04ukICZcpye8h6eenKR9J1
 7dhtggnCd30OnODHJZkB5C5wTZWyTZZ1OXzmCkgogb0pMlMK411htMwu+3plfBVa
 7KdeXBdf+IzBUwwpl+AEqFxPX/xpICaQPfifIred4d4hJ+AB0M3UWcJRXPx9LV8M
 yr0p6kCwraset/iXC3IcJPyilId5NJQWvRp06ZhclKjJZIdj6qzEtOymFg+vyhiY
 mRb4sg==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com
 [209.85.210.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98acx3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 19:52:58 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id
 46e09a7af769-8615cc92488so4485018a34.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 11:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797277978; x=1797882778; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=pY82gOq7AZ38XnBEOktFpa2etgqjRhDI+wvK01wMGBE=;
 b=FOPpPxflSqLSFcoNmEAWIfHGf9RqmbAbJNZJt80z3nUqr7+654GHpIusffA4RcQA3x
 OBfEGc3xDffoNWndSGCc1RRT5XCASy+Mb53EThf0rhdTFW6iPYd+BYJeIsPbw8/ucrhm
 4//qMpqnBSvlI6n0sBZ4+UJXM0lE62eox2kmBWtbhE4I66GiJCZde+TyxTcxQjGLkPo1
 Vb2DrddnXiOKEwtfk1MqBdN0Sie7hcHoFFZKRO9ZmOZmpoAG2AHiDczpkClG3hkvVMGi
 K3x4MGRo5oMlULQyzSFvr8hZxC9NQHdw4PWH1Lo2BX/APR6qUnhhq8OkAvNToorh2ma7
 lrsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797277978; x=1797882778;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pY82gOq7AZ38XnBEOktFpa2etgqjRhDI+wvK01wMGBE=;
 b=LcpJInwF34cnraouqFWRUXAwfnhILmf0FfcrqG3GA4HWR6vYc/j+R79jEPafhQHxQL
 h5ln6mnWR2WJqv4gV+l6XvOL8HVl21aBUZtEB2iw8jOjcx/JlcbXVTBTkT7mTCvB+Ixc
 jUSsb8GHkOewIil0RMQDlFiMJbp5/8bRXWyGidBRLgBOH5NmGQCKNjeqCiX2PyU3AZ8E
 zONjJ1atomsKoUs/63i8WYZczw07qBhf5iMoB5Wz/CtpI/eWzMdc+v1h96/2elcysL7V
 4ZTmvWdEfLpdXEDf1yhmgUATCIvyjWP0gira8z51eov2ptvJMDY5KCEPapfSSiUSSmvu
 tA3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFT7Lk9hF+Ts+hTZg7enrJMi8fYGiGFmFgwpm23gBUROJPwGMQBfr3he0eML/id6DAuHyDd8WtOjLvV@nongnu.org
X-Gm-Message-State: APuU4Z/Wj5LKLgrBAFmJ7GDy1T4v99x9qwQLw5n83gG0KeQEhk+O4rQU
 dwTzgKAtFtH6q26Iv+xRN274Bo9L7GhPg/kaoTLobjf5XRetH5Nz0qEbb4/pxVz0ePnG2uv45bU
 A+SWh41ApsC/KszbiEx8P6LPV7nPq5PUXuXVv6Ee2y/oZF0oWCeNVgAZu3A==
X-Gm-Gg: AZFdTZe45W5WqkZe4BfouFW40h5pqZRfbtSR9NApr9VgmmUS1q7r9hzvTb/xDCpQdZE
 Zp9qhy4J0yHPcjqPtNRnl57IrO1dMnHUwahJ0gGZYKmUfkf2EuASPh2vpcBeq+Nrnb3Uxsxhrtm
 3v9YsXdAx9wjfYmz3/sJGS16TJx6itobQ/1v/6fkOfC6PD4SMk01OgagQIwMPf00kb9YWOGSmhH
 VmOcEh3wHTXfDYn7TeGlGZurxyKKIlA/OcnH7JcguGSWMWzRaE0N9i5WNSHl+x5vNSAPPDs0Sey
 4kj4DBO7E++JDNfdV+PXm7YQVOF/WGoYjT7K5TkYtpHEVuPbJ8JHks/bzKrfHHNAkuH3YhN/0P7
 fugPHILTuglIsmXa4OygwC2eyH6rSgTef7J4aVbSnJRQOsv2cnX5beDeZDhyCFHFYrk834e1Ybg
 ==
X-Received: by 2002:a05:6820:4dc7:b0:71a:f082:3c7c with SMTP id
 006d021491bc7-71c5fb51716mr7451753eaf.26.1797277977553; 
 Mon, 14 Dec 2026 11:52:57 -0800 (PST)
X-Received: by 2002:a05:6820:4dc7:b0:71a:f082:3c7c with SMTP id
 006d021491bc7-71c5fb51716mr7451740eaf.26.1797277977186; 
 Mon, 14 Dec 2026 11:52:57 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c5daa4a2bsm8625778eaf.4.2026.12.14.11.52.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 11:52:56 -0800 (PST)
Date: Mon, 14 Dec 2026 11:52:52 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: Drew Fustini <fustini@kernel.org>, <peter.maydell@linaro.org>,
 <pierrick.bouvier@oss.qualcomm.com>, <mst@redhat.com>,
 <imammedo@redhat.com>, <anisinha@redhat.com>, <pbonzini@redhat.com>,
 <armbru@redhat.com>, <michael.roth@amd.com>, <eblake@redhat.com>,
 <farosas@suse.de>, <lvivier@redhat.com>, <qemu-arm@nongnu.org>,
 <qemu-devel@nongnu.org>, <jic23@kernel.org>
Subject: Re: [PATCH v2 05/29] hw/acpi: Build PPTT rev 3 with cache IDs for
 MPAM cross-references
Message-ID: <20261214115252.00003e2d@oss.qualcomm.com>
In-Reply-To: <c1895697-1985-4ca6-b9a9-65023b14514a@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-6-ruanjinjie@huawei.com>
 <ax-qZpLZIm62GUNL@thelio>
 <c1895697-1985-4ca6-b9a9-65023b14514a@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b20491a cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=i0EeH86SAAAA:8 a=8-CHBYM8wsp8IzyBc18A:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-GUID: 2ufDP3HhWwA6PnuDotHT89hP2mpeaQK_
X-Proofpoint-ORIG-GUID: 2ufDP3HhWwA6PnuDotHT89hP2mpeaQK_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3OSBTYWx0ZWRfX6OV6vcapcTML
 23oamixrYiYMMQgV2anCZNidlfxJRaVMtU4isiPJiIIozQ3qkxFJoun4ddQWCY0VZQdllstdqQi
 n/AsxQM+9hgiypGNyBypEAx+IY9846GqcLdKFccTIffDQC9YV6nfMuVuSsz4++spxxGMeiKyodn
 G9Hfj1zGh18xWrcO6T5Cp05JgmrDDE2KD1aglUwrG0di5i9Rv5LUFKXnXFauY4+H9ptBBPX2PCf
 vsreX6KeF5EFFLWFvgXiEgirzTZa9GZ0+6xE18FSpAsdo9vRQrb14Z0pJTk5R9s3Cv28Os0FbnX
 8N4Ged+KciNI2fFLL/k0Bnxgv8oh8P4ywNb6aNi215lGNmV2reF8HmiVRL1HoJPfAqsxpLMyG1h
 L0QnhQ1iT1KPAtrjxH77HyQUoo7S2Mqjp7XqMP2ueOyPZmJiK/ZullFMpXW2j/m321FfO4Jh3a/
 P9iwYj2X3lB60rsOOIA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3OSBTYWx0ZWRfX+ReZC3L/ZkFh
 qSg+BdxEd5E7WhHBZAkzHjXH5rpDQeHfen28sGvJ39IWcPTwHhr9kq/tqsnNWNxbzhG+XtuHqig
 g4eccsTHO2cU5+bqAf8vhmt3TkewIkM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140079
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 21:01:08 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Hi Drew,
>=20
> =E5=9C=A8 2026/12/14 16:35, Drew Fustini =E5=86=99=E9=81=93:
> > On Tue, Dec 08, 2026 at 11:57:49AM +0800, Jinjie Ruan wrote: =20
> >> The MPAM ACPI table points at cache MSCs via a cache_reference that
> >> is resolved against a PPTT cache node carrying a Cache ID (only
> >> present in PPTT revision 3, with the Cache ID valid flag).  Without
> >> it, cache MSCs cannot be associated with caches and are rejected.
> >>
> >> Bump the PPTT to revision 3 and give every cache node an ID. The
> >> encoding is implementation defined, build a 32-bit ID as below:
> >>
> >>   bits 31:24  cache type
> >>   bits 23:16  cache level
> >>   bits 15:0   index of the first CPU in the cache's topology container=
 =20
> >=20
> > I noticed while working on the RISC-V RQSC series [1] these cache IDs
> > result in odd looking resctrl schemata. Linux uses the cache ID as the
> > resctrl domain ID so a machine with two L2 caches and one L3 shows:
> >    =20
> >   L2:33685504=3Dfff;33685508=3Dfff
> >   L3:33751040=3Dffff
> >=20
> > This is not a big problem, but I am wondering if we could do something
> > more user friendly. Maybe it would be better to=20
> >  =20
> >   bits 31:4  index of the first CPU in the cache's topology container
> >   bits 3:1   cache level
> >   bit 0      set for an instruction cache
> >=20
> > The macro would then be:
> >=20
> > #define PPTT_CACHE_ID(type, level, cpu)                          \
> >     (((uint32_t)(cpu) << 4) | ((uint32_t)(level) << 1) |         \
> >      ((type) =3D=3D INSTRUCTION_CACHE))
> >=20
> > The schemata for my example would become:
> >=20
> >   L2:4=3Dfff;68=3Dfff
> >   L3:6=3Dffff =20
>=20
> I'm fine with both of the two encodings. What suggestions does everyone
> have?


Don't care.  Drew's version only smells better with relatively small
numbers of CPUs.  It'll get hideous again with a few hundred / thousands.

Hex would be nice for the resctl print but ah well.  Let us not over engine=
er
for that interface.   However I don't mind which secheme.

Jonathan



>=20
> Thanks,
> Jinjie
>=20
> >=20
> > Thanks,
> > Drew
> >  =20
> > [1] https://lore.kernel.org/qemu-devel/20261129-riscv-rqsc-v3-0-dc15db6=
e9915@kernel.org/ =20
>=20


