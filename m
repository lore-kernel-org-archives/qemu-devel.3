Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A105D606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KJSX1znj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdj0E-0007tB-NU; Wed, 16 Dec 2026 02:00:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xdj0B-0007sp-9e; Wed, 16 Dec 2026 02:00:39 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xdj07-0002QW-PB; Wed, 16 Dec 2026 02:00:37 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG20FdX2335102; Wed, 16 Dec 2026 07:00:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=hKECG9
 QVQRREicG+MS485O7qEg6PE3yUKTWaLpK+EwI=; b=KJSX1znjDOfkX6FgnvVdDw
 Oeb75b7wdXTY5fTtL8bsYI30uI/P3nLERHuFB5CZOihIgp1CBhPQAmAfs9+OrLrv
 b4k/PCgke+trk20wRPXqUtFG4/g8U1NMJGItBY5IYe+K+hvuYUujjSlFlckkq/Dx
 mudaJQNMhk2W5kAJEjpC6EEtt2wUITdLhopEVwyZcMaVLJ2tYOs/sGnj4hGBRT2R
 mPWjjaaKHkeqwL8zA4Id9knVV+g1RvKTMEHVRPGVQaXRR5nJM3SM6J65ksvE6qvP
 blJyb91lMgPUCKpq5SzNLCpeT9PhQChB9p5VKZ1HKCE/5fyGdxcZfQBdz6oWok6w
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwch72-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 07:00:32 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG1nFSd3265767; Wed, 16 Dec 2026 07:00:32 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4ptc73c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 07:00:32 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BG70UNQ30933582
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 07:00:30 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 192065806A;
 Wed, 16 Dec 2026 07:00:30 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B61F85806D;
 Wed, 16 Dec 2026 07:00:27 +0000 (GMT)
Received: from [9.123.0.66] (unknown [9.123.0.66])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 07:00:27 +0000 (GMT)
Message-ID: <e2923938-f74f-4d4f-983e-4e4bff398335@linux.ibm.com>
Date: Wed, 16 Dec 2026 12:30:26 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] hw/pci-host/pnv: Reject an invalid PHB version
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org,
 Harsh Prateek Bora <harshpb@linux.ibm.com>
References: <20261215214043.72103-1-philmd@oss.qualcomm.com>
 <20261215214043.72103-2-philmd@oss.qualcomm.com>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <20261215214043.72103-2-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b223711 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=EUspDBNiAAAA:8 a=B5-OrJX4ViLKjSL7yv8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: rnjiv2hpZApWUm1poauUkMUbX0jz2iVK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyNyBTYWx0ZWRfX1mS5I43d17D1
 fQXVxk3cIRxb4Gim0cH90U6iqokh1bi5rNEfYfl0DCKcXkFDIqPHg/HLwUgm6wvi8ZQMsdY36R2
 u97ni3yl6iYMGPaxmYjshAFCLOWvSgc=
X-Proofpoint-GUID: wEiFxaG9j5oQwPiJ0Ki3MKPCMiTfN2bY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyNyBTYWx0ZWRfX841weX1IPqjR
 e/2T/53QwIAlUGuBZAA/6eHv3mE536Jytw+0TrSLOGqV8BxFyPXKRKLkZSE4nOsqwNexILMY/aJ
 zf3dT7DGkw0kr4hUhS25XM1iHaZU9T+LIjVzM6XwfZ6QKp7b6EHCTJlU5yGxq6bQkfa+dCH4cEv
 RTJ3BBSslNp6XS5DLF0YMlPcsh0DMdw3R861dRhBFT+xDyqarRuCqDo+JERQllu7AvGwyVylKTS
 SBGv1lCUtRhfMFfhsjIC36yS1rCjAMP0Kl1Ipux435puaBLYMB493nu3CPTJ86B6k22K4R4CLg8
 QHKnDWCt7wsR+jR84525oACTHatI11L8NJhrCeSctHQNIu88rDiOSnKdhXrKaPjgP3kNgoaF0ys
 1uUYafJmfzF9qMZogB94SwHl6U5OcgaadaESsByLeBeHB1FOETfLrZ646PYYRqg8bX5kkcGqxT5
 y5e3c5UFqq4W3BWCkCw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160027
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HI Philippe,

On 16/12/26 3:10 AM, Philippe Mathieu-Daudé wrote:
> pnv_phb_realize() only knows the PHB3, PHB4 and PHB5 versions
> and hits g_assert_not_reached() for any other non-zero value.
> Report an error instead.Makes sense. The version is validated before creating the PHB
backend, so returning an error here looks fine to me.

Reviewed-by: Narayana Murty N <nnmlinux@linux.ibm.com>
> 
> Before:
> 
>    $ qemu-system-ppc64 -M powernv10 -device pnv-phb,version=6
>    ERROR:../hw/pci-host/pnv_phb.c:132:pnv_phb_realize:
>    code should not be reached
> 
> After:
> 
>    $ qemu-system-ppc64 -M powernv10 -device pnv-phb,version=6
>    qemu-system-ppc64: -device pnv-phb,version=6: invalid PHB version 6
> 
> Fixes: e4e6db5283f7 ("ppc/pnv: add PnvPHB base/proxy device")
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   hw/pci-host/pnv_phb.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/pci-host/pnv_phb.c b/hw/pci-host/pnv_phb.c
> index 75f8b2a549b9..8695254c0607 100644
> --- a/hw/pci-host/pnv_phb.c
> +++ b/hw/pci-host/pnv_phb.c
> @@ -129,7 +129,8 @@ static void pnv_phb_realize(DeviceState *dev, Error **errp)
>           phb_typename = g_strdup(TYPE_PNV_PHB5);
>           break;
>       default:
> -        g_assert_not_reached();
> +        error_setg(errp, "invalid PHB version %u", phb->version);
> +        return;
>       }
>   
>       phb->backend = object_new(phb_typename);


