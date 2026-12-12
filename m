Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC25606A31D
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hY3dhH6B;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XFqH3v6M
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcBCl-0002yf-3K; Fri, 11 Dec 2026 19:43:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xcBCi-0002x4-ET
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 19:43:12 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xcBCg-0006Bs-9t
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 19:43:12 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC042xW3024739
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 00:43:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 91nuyEgQ8r46Z9ExIyuNVtdoHSca9nzD8REitGlooiI=; b=hY3dhH6BTRL0r5GZ
 vyoU1mmN41rZrR7y0lGGLoMDipfkvRZg/c/ZaOlWSq0++2gXq/d+b3n6pFdjx/s3
 PCuV0OQz/85ASBVS+90tCDct0BCXisl1PnK4pkj0hxNGwPNjoxe/z8OBHQICFUs1
 rMIuJ5YDcE3pReuKnnrRAg1o6LHrD2ySCbBY8onuRjSjMt0jryVEomumlj7MvFDA
 AGcsvtNtloyPoKml5/Zc/HkBeFTzo1+vaL3xinnqNTx43egay8fzeRVRmDORTVFv
 iza1neyFHHKcPoGfRV0J6OR2zEGKQ/jboKJsnIMx5EKXq1KynMcmQteqhX62VX0O
 kpCbCw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8nsgbx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 00:43:07 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-387504b29bfso3002957eec.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 16:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797036187; x=1797640987; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=91nuyEgQ8r46Z9ExIyuNVtdoHSca9nzD8REitGlooiI=;
 b=XFqH3v6MOrmiS7TecQV1JuMuoJN0wzpg5XKxJt0VbrFMZgCDPFylPXIHx7GIHAfaBY
 RjhshPfNo5+kubxelhD/XGAHgML8dLDU1VZoAt4Gnl5V/kN1igfl/7FCYcfN/eboIVjt
 UQGg7RCZDiiU3WYtrevm9+MVa+b/EPcsDiU1VkHpU5BSdNx2yL3JmRLLKRQnNU00n31c
 6oRGCGOjWycXAtgzx4i8udZgUj89bNNg3KYgwQ5tI+0Gryp0WG4MPD9eUWvj0xPcCNQ2
 3cEiQbRyoyrsPEoEvJKo9hGi0KmXnoldCd7Fgt5fnAWMkCfyaIH52WGhRcXlcJoMUMkr
 rvVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797036187; x=1797640987;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=91nuyEgQ8r46Z9ExIyuNVtdoHSca9nzD8REitGlooiI=;
 b=cQAf+lzumHohSuetNkIugyJwlaXQzuXTSK6NHLMt0HZKRFf3XLQxAj3tZqNrtCPBTh
 bE7nwxtzhpdY0+/vURX6Pj1W9DuFTt22M4ej56Kp+kmB4fAwOgJsaer7YdhJYKb20ff6
 RaF1iYRyKv2kSxh270CiYhtzlX9OkhsKB61uy0Yvv0adwLLqKdiRza3UiRqX3sW0fgW9
 JD2BmnZmUZKCnrM4NgmSvfLPPe5g5o5DwbxMkAeD89L7ot1PXJh0D8sMMzrdrvwrTjrs
 2ESD3/u+CZvJBczh1OKO3Il2EeAlcOf8uXOJl0AF1NShvuVb2knX7Pb+YkZRv7Cdxy4K
 UYMw==
X-Forwarded-Encrypted: i=1;
 AL+hErEggLD/E+yNuWD6sxw0gEVHZ8LLzuEHrHifCfLaTsUQfPb2ZJE3EGiTRiyT4XjW9gn2+S0Dk5KCpBjP@nongnu.org
X-Gm-Message-State: AB4q+uFwd13uwQ4tm//5M/+owlYzGObzQ1Rj8EFw/+pSL9s6eZmpRRHp
 HIw+H0ZWHufzIW4Jcf889DKSSrLkMdTPtlvhdQpc4k43TggN5aJPo4HBl+SrNk/hpaTPYo+Dymm
 yS9oH2Khkx8YfyHn/PttMrIy1ugDyiE7WnQEcj8e8/RTK33UQ15pDqaNJ5Q==
X-Gm-Gg: AZFdTZeAxeTF0BJc4xg5KtqbB+PgN4cVwB/ugPRKz4YzvVu3LBx24m0SMwM+T1NQpdV
 Dp1GiouBCzXJRHcjDC9OWzczIeOtJEhUXab3EMXO0g6KWaDHiD13W+UWZurZ6KjUdyoquBbknLl
 s+4Hfp6bSPwexZOkbRV38Mlr1Fi8vPB9ZBbJrxuakLaEeiH3G9UuNewtk6t41Q6wkIXB9OIB3+m
 m/dOSdskMI9sN39bdnO++u4b+k5fVRKdxTDQN7D0oFVOl4c0AIspfEJggKFEyC/uuKhY+KHApye
 bXaOGflvxUdkJfFZZ/J/foJ8elHhJVFm8B2hqjlWGWz2KuIJqXotpnRDy7+YJFLjqAfWvjpW1UV
 KgHaHLjSffYNLoiC/ObseBteUz66ioBaE6mVrwRTgVI6XV+alVQnuXB6yBAdlfbptbDKrGXpqWi
 JhfcedYzE4cgF7+MnKAPhFqz11R385bmSHixBSz6NZ444=
X-Received: by 2002:a05:693c:2d94:b0:387:6059:8c31 with SMTP id
 5a478bee46e88-389e361f486mr4694977eec.21.1797036186604; 
 Fri, 11 Dec 2026 16:43:06 -0800 (PST)
X-Received: by 2002:a05:693c:2d94:b0:387:6059:8c31 with SMTP id
 5a478bee46e88-389e361f486mr4694962eec.21.1797036186067; 
 Fri, 11 Dec 2026 16:43:06 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76d7677sm1565042eec.18.2026.12.11.16.43.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 16:43:05 -0800 (PST)
Message-ID: <09fba7ee-3083-497f-ad7f-0e8b2a5026f5@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:43:04 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/51] accel/tcg: Convert victim tlb to IntervalTree
To: Richard Henderson <richard.henderson@linaro.org>, qemu-devel@nongnu.org
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAwMSBTYWx0ZWRfX3zjrnyw+/b/X
 jsPCBrELi8XDwMMpGF4rmHgmhl8OLWOsYZV8WtREBnLDi7FE1dYZ0RH7n/jSL63dUQB39rRGKbl
 PvTWBBRKYEhjism0CFuQ4qqlmbRe11I=
X-Authority-Analysis: v=2.4 cv=L5+I0OT8 c=1 sm=1 tr=0 ts=6b1c989b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=NEAV23lmAAAA:8 a=ehYRL7wMAAAA:20
 a=zNzHqWp6md0vwblSmfYA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
 a=cvBusfyB2V15izCimMoJ:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: WbT6V5cuzPxY_BtohtW09gt8-oYM7DHQ
X-Proofpoint-ORIG-GUID: WbT6V5cuzPxY_BtohtW09gt8-oYM7DHQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAwMSBTYWx0ZWRfXymSlFqwx42Ey
 /rDfrcL9wwatRI3cENIi3PHn1VIGI/GOYHBOy4//Ku0cWP+oq3IUozbTvWFNpZeGhqGEOETUNYf
 e0HyXAYIKOdLepQ7WUi33uRfR8y2HhcoZoIvznYwzg9T2CVSD30YpY+EvyPmULuqhKkFr9Wcw+e
 zXczAdwz+nsSbQ0rcjJ49hymBMA8hzyM8/HqUafJfjhYwcov6cv9bx652mQ9ZKdp8miEGd6UbUQ
 lvL2EvJrqsC4SsOPfUlbSceFiXIgWptgRbArkFacfgeL08RlWgw+aI1UNxplnKBfNxsCwD7jsNE
 AbNWztbYm4XdT/JLCKD4ZBnZR6N5Gig71LPN9KWNKI88f91gAiTqhAtQ0Kwpcb6y3pCf/QjoYnu
 Llo6QhA2er1lNSRoq155a25oLZR6Le1/cg7t9LgZln/xmVB/PDpME7IjhkooXU+MIqIzNGfSaDi
 qqWThj+tr7RCsDLHfyQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120001
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Richard,

On 12/11/2026 3:41 PM, Richard Henderson wrote:
> This is the first part of a plan with multiple goals:
>   
>   - Fewer guest page table walks
>   - Better support for large pages
>   - Softmmu for user-only
>   
> Here, just the first: each active cached tlb page is linked into
> an interval tree, not limited to the 8 entry victim tlb.
>   
> On the way, finish converting all targets to TCGCPUOps.tlb_fill_align,
> so that accel/tcg has more control over pte installation.
>   
> v2 was back in 2024:
> 
>   https://lore.kernel.org/qemu-devel/20241114160131.48616-1-richard.henderson@linaro.org/
> 
> Pierrick noticed a performance issue at the time, which I had not seen
> myself.  That would need to get investigated properly.  I post this now,
> without having done that investigation, as a refresh of the set and
> because just today I saw two related patches on list.
> 
>

nice to see you posting this series again.

I didn't reproduce the full graphical boot (like I did for v2), but with
a small image booting and running a single command, with -smp 1, the
difference in performance is much smaller - still visible though.

x86_64:
# https://github.com/p-b-o/qemu-linux-stack/tree/x86_64
$ wget
https://github.com/p-b-o/qemu-linux-stack/releases/download/build/x86_64-0ee26fc.tar.xz
$ tar xvf *.tar.xz
# INIT is command to run
$ export INIT='bash -c "find /usr/bin -type f | xargs -n1 sha1sum"'
$ hyperfine "./run.sh ./build/qemu-system-x86_64"
Before: 3.615s
After: 3.930s (+8%)

aarch64:
# https://github.com/p-b-o/qemu-linux-stack/tree/master
$ wget
https://github.com/p-b-o/qemu-linux-stack/releases/download/build/master-cd46e13.tar.xz
Before: 6.440s
After: 6.770s (+5%)

riscv64:
# https://github.com/p-b-o/qemu-linux-stack/tree/riscv64
$ wget
https://github.com/p-b-o/qemu-linux-stack/releases/download/build/riscv64-1e0f695.tar.xz
Before: 5.293s
After: 5.700s (+8%)

That said, it's may be worth to accept it given the benefits we get,
especially for large pages where we'll reduce number of walks (skipping
it for each min page) and user mode future support.

Regards,
Pierrick

