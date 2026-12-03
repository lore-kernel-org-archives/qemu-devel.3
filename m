Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF732606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KrNiwqL9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hTWcjnK1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAPW-0006lf-2T; Thu, 03 Dec 2026 12:15:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAP4-0006Vb-P2
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:15:32 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAP3-0001Vp-5Y
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:15:30 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmTl73918660
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 17:15:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 R/5i/dO199gmilCa6iJ5N75AGGNQnQ90aTRtDHrIY18=; b=KrNiwqL9WCD2oRns
 Eq1/m82j7DfrSFgaPYhzFLyrlsY5B4yxBe7IctWjwTPYxup6G9dvc8+muLPQFhmX
 CxrxezMwCp4z6o03BqIlHrgVnfnPTofXjkIMSgSB/g9tBLoWkEhf8Affva2gW1zk
 JTS2dQ6gYzl+rK/SRsIhLd3jOYSPDjJ0zuf7BuRKrjykOUkMjUjXX0quWYTeBmT0
 dR+enqICDf9j5pM6jFCD3XLhLBh7jp8u4/KKwR3OL/i5TzkfTXnYVFQTiPV/BIZP
 CtpaFbX2NoqZUczIYrbwL5rRu2V59LCy52GzZo7rVZ1qKBU05w9fmxfkp/3sVirZ
 2mJqLA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq1c2t-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 17:15:27 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f05b674e3eso854455ad.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 09:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796318126; x=1796922926; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=R/5i/dO199gmilCa6iJ5N75AGGNQnQ90aTRtDHrIY18=;
 b=hTWcjnK1Pb3JacNM77k3CKOCepB6ncKgQO6HVIMRhu3LUZ8cOgOZwaR0M+ZisAOQBh
 YU2Mg3apnuAQAhubSXfjEs7ELLAl496VvQTi8tunnpSfXY5+o8Uxx/dtqCn7cGapl9Xn
 TEyWyGS66ZwCNY/QvaAkV3dfDR5lp73Ft9FUuAREef7Y+da0l3iILzU+RNzlcRru+sPV
 6Qcms2ey+u/iOdgVlo1IjS3oiQgeCBhdhybz81xf53fMqxWkw4zkH5mdsAiDuaqRfo1+
 v1RHeXk3q/vL6kpTCNFZUqIGsJvGlWwbHQC2d6vgLrVU2w3myU78K9Y3/7CLei4sImeH
 5fTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318126; x=1796922926;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R/5i/dO199gmilCa6iJ5N75AGGNQnQ90aTRtDHrIY18=;
 b=Do3521f92rdCI26dhaJz9ZWdVxBlJvFQn02oArwD3O7fAUCY/9JqLPunqX73159HRC
 l6vMX7E22VE+t7RWxqnAlvSbsA0J+0JPOEp2S+SxSTjowXU0I3oeGo33htm2v1+Kl+1y
 of1WEK4HNX8Pm4oBnvk05NqP3gADB2jcnK26RbOJxPm3WTwhKnCrfahZJh7w3wUj4r2g
 etMjFAk8wP1f3Anueh6sP5gmjI3AEgITcImzGgyK9g6JdZojd+au2Ps83Ilcr5x6Hxt+
 VxJv0e3bm0Qi50XlBFUcGyC2eziYo5HrmaluJuv/IpbWmLjf8jw2hm1pKiP6o6DcWfje
 ezsg==
X-Forwarded-Encrypted: i=1;
 AL+hErFmQYtr51tvCgk15pdSHEjG4rt0ucBkeShOTLztSgP4NbN/g6tbuZSvJPXmovOj65PCRPPPAZbUr4cy@nongnu.org
X-Gm-Message-State: APuU4Z+q6QFiFi3i6DH5MdvANXrYtV9B09pPVs1H4yLyH8bhWN9JSfyq
 WV7GOPNp1/p+UsPO/VDD356B5btbMa/cTSHo17Y2u5+VSapu+6LCZwzr1hQD5/yQw3zmRB5yj9v
 /ROuAzw9JsYz3x9RKhOiOIWYOGIuoIV+iA3Nsrke/PBu4QqK2iRh9hgL1yQ==
X-Gm-Gg: AZFdTZcxZczeqlrxsWyD7mh/O0i7Mv2uK00B6fcaJE9yyCJkONF7/5WsmpzB3opmjSZ
 CzrR7NBGthuhH/syUseiY3YBj1Z3b0HNGOtNZE+GccArDGeftgGkUbS3dJ+Qgc7T4xy9GUxOovf
 Edp6D//8x9OLzF9Iu+m5FsxzpL/bKzepzp4KC9RjsMv3tpBkEc5nwmqqf5dupWu5eID0Grme0ZA
 QRzS83LIKyS7SS6sPRlfbevXOTksrrvDIk1BmpvxhCiBP0BCBJ2bowJoV0lJG/NcTE9KR6ex8d6
 gXM9q4qvURsq1QTkHGUTkzRtifHi5isg0VELQEx2tvCYyfIg8xvIgDcmOahKQDaIHjeVdi7YJ57
 o7w2gMys+5QU1b9fm2uMsJj4SsV++/dLtrEYmYpFFSpKlROksWdefDqJfCTrDO43jPxJOiGZC2b
 NIysXyVEc=
X-Received: by 2002:a17:903:19cb:b0:2e5:c563:c0dc with SMTP id
 d9443c01a7336-2f03f1c06f3mr469615315ad.42.1796318126035; 
 Thu, 03 Dec 2026 09:15:26 -0800 (PST)
X-Received: by 2002:a17:903:19cb:b0:2e5:c563:c0dc with SMTP id
 d9443c01a7336-2f03f1c06f3mr469614945ad.42.1796318125465; 
 Thu, 03 Dec 2026 09:15:25 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c42a6sm226537505ad.23.2026.12.03.09.15.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 09:15:24 -0800 (PST)
Message-ID: <ee68ed8a-b50f-43e7-8988-fc182acb660d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:15:20 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: enable cbo.clean/cbo.flush in linux-user
 with Zicbom
To: Victor Jimenez <victor.jimenez@colorado.edu>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 wangyang <wangyang25@otcaix.iscas.ac.cn>, qemu-stable@nongnu.org
References: <20261124213959.1699580-1-victor.jimenez@colorado.edu>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261124213959.1699580-1-victor.jimenez@colorado.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OCBTYWx0ZWRfX+InkU6nwFwkP
 q/48krGiSDv6r5uLRy2qtAmAuRE6mAlV39N2sAdneUlH82fU7VpHvpqkmMqpEdhOHNlIuEvoAy5
 S6S5fTuEAoWwAJlhoABVRWtowM93yDY=
X-Proofpoint-ORIG-GUID: XpnRQHo3ErcEzBfyOIKaPWC-yIUJaQDC
X-Proofpoint-GUID: XpnRQHo3ErcEzBfyOIKaPWC-yIUJaQDC
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b11a3af cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=S122YuDuOSDkTqsUIgYA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OCBTYWx0ZWRfXwSBxZpcteLwn
 Mn2VOy1Vlz8W+a1n/2hCBadlsaKjSM8YlwFlg5wMUjBZLITfUyCMJoKioplGWYXAL+08Mgoh49h
 G0474nNclUSoga1Se2GlyGREForDm34dAWsOx4X70B2cIGIl53suT2lH37zKPTPfoDqCvBn9VyM
 4R2W0c37FCc6KvG11RsEWfi5lygPmVjBmFI7wDpD3drvwpke6QfG2mJgrqiCgF3jixqYU2oT8h+
 c6fBetnDQ/2mpVkNzx67mTqty0xINvS3d7gnzxEqF3hJ/gKtA7Nfvws3wavSEEhHi3+QemyHN7g
 JLR4BdQnedyqn2yBeiNaua9ozoCS5PYzJucQ0bxMrM/s5vG9WPjtMuHB/CeeIymaUoE34dmgMzK
 zOS0z+ILa/4Okp4fa8wSWq6HP/drxdIJvSY89EssRYMZjTZUAko5HqVnuWcNe47achh+3z+IvxL
 x9b+mkqfXzGlpwqnxXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030068
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/24/2026 6:39 PM, Victor Jimenez wrote:
> Linux has enabled cbo.clean and cbo.flush for user mode with Zicbom
> since 6.15 (Linux commit de70b532f91b). However, linux-user only sets
> SENVCFG_CBZE at reset, so cbo.clean and cbo.flush raise an illegal
> instruction exception, even though hwprobe reports Zicbom. Set
> SENVCFG_CBCFE as well when Zicbom is enabled.
> 
> Fixes: 12289f2f9a0f ("target/riscv: honor zicbo* envcfg gating in linux-user mode")
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Victor Jimenez <victor.jimenez@colorado.edu>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/cpu.c | 9 ++++++---
>   1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> index 15c27f4ce4..09332cd32e 100644
> --- a/target/riscv/cpu.c
> +++ b/target/riscv/cpu.c
> @@ -1077,13 +1077,16 @@ static void riscv_cpu_reset_hold(Object *obj, ResetType type)
>       env->priv = PRV_U;
>       env->senvcfg = 0;
>       /*
> -     * Match the user-mode view of a typical firmware/kernel setup where
> -     * cbo.zero is enabled for user mode; the CBCFE/CBIE bits stay zero,
> -     * so the cache-management operations remain illegal in user mode.
> +     * Match Linux, which enables cbo.zero for user mode when the harts
> +     * have Zicboz and cbo.clean/cbo.flush when they have Zicbom, but
> +     * never cbo.inval.
>        */
>       if (riscv_cpu_cfg(env)->ext_zicboz) {
>           env->senvcfg |= SENVCFG_CBZE;
>       }
> +    if (riscv_cpu_cfg(env)->ext_zicbom) {
> +        env->senvcfg |= SENVCFG_CBCFE;
> +    }
>       env->menvcfg = 0;
>   #endif /* !CONFIG_USER_ONLY */
>   


