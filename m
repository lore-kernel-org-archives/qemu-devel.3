Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62827606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CKtmfzy0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EyzhP0Bn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc0Yw-0003ez-Ni; Fri, 11 Dec 2026 08:21:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc0YH-0003aK-Ow
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:20:47 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc0YD-0003pU-Ih
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:20:44 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pCn62380337
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:20:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 CkHevuh0tQS/YTJSvgiNFPgJYVG7d6QGsoR7qCHC5Es=; b=CKtmfzy0WuxOecck
 1xUp/3vqlSy6SSjyika5culbE382lPkc+fEwxSsLYNx9g0sJk1D1EvleMhMZ/1a/
 9FajP3hpRhXyURMjpCNS+f+y0J7IaeL54Vx+7SGA2k7YGncr+Ir1agk21aOOqQmA
 ivn282r2MKLYE7POOH2kdsloqDtUVHjU2TE7GYlcamPMwlbFhM6FlNaSWgg8kxLn
 myXOvUO/12NiyZdp4jNK0WSyVIZgs9z3b/LUFEDiQ+t+jLnWRJ+HZSWl7ylUxCTF
 tRkvBd2J7Aog60sucRj2gzYfscHeResM0I3og5W+BwFMH7O/vs8HoWyGA0JcFNfr
 xmmbqg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbah9p-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:20:39 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94a7d3639f5so163072685a.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 05:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796995238; x=1797600038; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CkHevuh0tQS/YTJSvgiNFPgJYVG7d6QGsoR7qCHC5Es=;
 b=EyzhP0Bn58tY6bFmStHQ2BVM1RyCJ0ivc9m77EdTaB0NBOYwt5sApremQDiO/cQeXF
 FJCBjFTPWQdEgEsiSCerfwUoJZLD4yuuUdAz6Wwxm7fEazT4P8gM7ySHxXwQAxnapanx
 gB4j702mATFc/CZodUd0ZpOP9IXofCp+YNcJnd+idIXtd9BK+odOSC1FBNrL/w3iLJfL
 0maM0KYApcVaHigqPrj1ka2m3zz1wC2AVnVe2hcUinru0DjnxJywvZ3xuOtsA+bLluJ+
 6cUR7pTWL1LO+rf/oaAzQgq964D6DKjmGZEKb9TG1x5I9Cvh4YxMlhULeXyrTyNb5Iua
 73UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796995238; x=1797600038;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CkHevuh0tQS/YTJSvgiNFPgJYVG7d6QGsoR7qCHC5Es=;
 b=uRjQ2eLfSp0V05SurV+z0Jg+FNhAuz//hzIgoYZ6phy66HUMezoSK+qYBHBHK8drqh
 xcaen8ATGcUmcMZ4KwbQ3DDxys630a4Q6YHU/Fp79ljHOU8Gb8/BMuPlTS0A0gbagHl/
 JfZnvEyfvmE6j4JbOrz90HPlkBBQxaSb5TUNnhhNBowCOEZeESZ/s3JgR3rNa6IwHrx8
 18FX5tE7GHO0+GI62qbWjwH+3P/AIb+MlbJBZWwCxK/OPbdDmzl/D3Ooqr0CjEqq57wJ
 uzkpN+RNkPKOTtTS5wrnKTbygrGs3vYAuOS0cAEllMWZMoIxggH9HG8pW2FD8IHz54Te
 KIBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGQdyD6JarLyAdYnLac541qtGXyRTzX4JJ8GWFg7ANrlnXgKLUjUHhg9+MJ5nZyX5epaYf6QDKuZUWb@nongnu.org
X-Gm-Message-State: APuU4Z9cYlVzn6Swz5cT3dSvtf8eUDLFUMePl+34HhqiNpEAYB1n2hNo
 L9Cx5a+i/ssHChSGRF4QAjJtET9/Wf7XrgdUvGZVVMd/aF/r7jXrwi7NqwJAuJToNZaAeXrwOX7
 6AX5TbwBG2Be54SLdgfVryEWdI1RUYbtVyDDndzUvuc4/RaZzkoEDIlbJNw==
X-Gm-Gg: AZFdTZf/KRRtrDwCS0iaGJc1cYxbxvGvv69Wpd8LPBnbS59Bg8qUhlthQqe8vUJiJRX
 7swhcamnN7YCJu22k2Sq900oqsQ2HfFqJpYKOhJUEZIu783JZQyqZ3vpybpPdX2JXiMd6w+sKqN
 qIWD74vJhcbIJcSoQ+Ts3rtiwnF4+j3nhLXLXqzYbvOiuA89VHPSnriiBtHKviOdy3DiJe/q+J1
 kDyMzOg++IreM8SwRHBs+fkIokgMdkQmm+x7bUfH0jrk4a/o0Q9eM8uwkbzIhioIH5e2bZIIfG5
 l3pKE09DsYB0x1TXhP/Jf7EUsLQ+/zlsdVDPD7AugaX0nFee5CMGQCOs1wwFOTkefVe431+KjsU
 ia9V/LHVEGP2HWr/T/2qeWid52TyFmJdgXHHq6fQPrpre5DrS7+x++e/tpsbSfZh9/ZpzIjo824
 hqj6PACUE1Nw==
X-Received: by 2002:a05:620a:2987:b0:949:75f1:e5fe with SMTP id
 af79cd13be357-94ae6f0c192mr358633285a.73.1796995238417; 
 Fri, 11 Dec 2026 05:20:38 -0800 (PST)
X-Received: by 2002:a05:620a:2987:b0:949:75f1:e5fe with SMTP id
 af79cd13be357-94ae6f0c192mr358627485a.73.1796995237861; 
 Fri, 11 Dec 2026 05:20:37 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae50f3232sm233686685a.37.2026.12.11.05.20.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 05:20:37 -0800 (PST)
Message-ID: <27e0de97-d1a0-426b-8adb-0100f1f12645@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:20:34 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: fix scountinhibit clearing non-S-mode
 mcountinhibit bits
To: Juliet Mathis <julietmathis2004@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Chao Liu <chao.liu@processmission.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Samarth Sarda <samarthsarda@utexas.edu>,
 Dana Coates <elladana.coates@gmail.com>
References: <20261201181301.2133-1-julietmathis2004@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201181301.2133-1-julietmathis2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX5olspta6Xmch
 LX3LeuPLAD7DxudtF6SxQ4fwMF9Eg+VW4aUI6BWwDxGU7UwIvIDpNGW6fk9KDzsTvzAZlKgnCT3
 LRiAsX9rS8rFJvdstMhXkw9ufTrE+d8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX3mFVm8lDeZH2
 fP0cL3qu9CT+x0Bwj1Q4O6IKB5UMYUkMNtBDg4kRutn4/kKs5umTrE9J0iTCSGKF89RGxMCCPHA
 KtecLQYOrBHMpwI0IXjFOxh0ksxC+5gc6ZJHT5xSm/rTZKZjlflHJCAjzgCWAxGwGTt/LyZ/om/
 zDSntTV1+C8xV0aOS9gXqKHGn21MBGETSpVA8zUzSrGbHaRJ31MkKCt/wYIPisTkj4E6Mm485ZL
 Etoe8LplR12HJKJbXDr/58B+DqKIh/xR0XVAV9wijqNU7CibL6jbuFWqPeVrALNK/Zdzi76fcSr
 1IQHKojPzt2qEC6DrT86sN/pLdBk4hJypzSD6fMml1sFXC01cVFXLrRkd59YU/PR/o6I5Mwdm7k
 FamNEAM7+4Mi00lazhzenhe5OhmSjoESG5Plba5pC/KflH+GwV5DdUYQmtrJyLlHGOM9cUiPVOf
 4fPj0K83iaJeyQHQ4YQ==
X-Proofpoint-ORIG-GUID: UjZWGX9i5q2-LjenmwkxaAOFI7osYSJp
X-Proofpoint-GUID: UjZWGX9i5q2-LjenmwkxaAOFI7osYSJp
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bf8a7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=cAX4G5e2tEKqstUlm-cA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110053
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/2026 3:13 PM, Juliet Mathis wrote:
> According to the Smcdeleg specification, scountinhibit is a masked alias
> of mcountinhibit. mcountinhibit includes bits for counters delegated
> to S-mode and counters that are not. A write to scountinhibit should
> not change the mcountinhibit bits of counters that are not delegated
> to S-mode.
> 
> write_scountinhibit() calls write_mcountinhibit() with the intersection
> of the value being written and the env->mcounteren, which clears the
> mcountinhibit bits that are not delegated to S-mode.
> 
> Merge the bits that are not delegated with the bits that are delegated
> from the value being written. This preserves the mcountinhibit bits
> that are not delegated to S-mode.
> 
> Fixes: 6247dc2ef70b ("target/riscv: Add counter delegation/configuration support")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4831
> Signed-off-by: Samarth Sarda <samarthsarda@utexas.edu>
> Signed-off-by: Dana Coates <elladana.coates@gmail.com>
> Signed-off-by: Juliet Mathis <julietmathis2004@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/csr.c | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index af444e3e6f..da2bd767c8 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -3164,7 +3164,10 @@ static RISCVException read_scountinhibit(CPURISCVState *env, int csrno,
>   static RISCVException write_scountinhibit(CPURISCVState *env, int csrno,
>                                             target_ulong val, uintptr_t ra)
>   {
> -    return write_mcountinhibit(env, csrno, val & env->mcounteren, ra);
> +    target_ulong inhibit = (env->mcountinhibit & ~env->mcounteren) |
> +                           (val & env->mcounteren);
> +
> +    return write_mcountinhibit(env, csrno, inhibit, ra);
>   }
>   
>   static RISCVException read_mcounteren(CPURISCVState *env, int csrno,


