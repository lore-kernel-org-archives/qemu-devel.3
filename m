Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A666606A32D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLlVhcKW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ERisJzC7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdbDs-00026i-ND; Tue, 15 Dec 2026 17:42:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdbDq-00025P-4W
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:42:14 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdbDn-00021g-Ha
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:42:13 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLHAZB109492
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:42:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 MvvM1JH/LvyI+I9H1RBLtiJJ+sJXf6g9zPKlzKdi0jE=; b=GLlVhcKWBEotf1Eu
 r8fsxhYHTgn0l2PBPIoBT6f+6G6w9n83Jp0a5i+k0ugxXbOhwvuPKvW1doA/xQra
 xxod+juvlNChIWRTcRP/Os1/OTs5lg0TRdxayKeGwYtng+04ocsk7Fn4GZTh09ib
 ERFsreocN0Ys51ncqe4OCuawyVmaSbm2LPrs0lmoHCtDT74EHxWXpZNVdEmaB0VU
 mX3qf1FuuYZM2KtVuwkoUQ/lOIWjd5tLCV9GTHI70FOvt7TPstGm8ZrQQO72nt6I
 Jm/7yffol9BJJIQ10+2ASBkMySghkcBo+xtNPiAbGKU2JuZgYKUFbftv4YdWJ45F
 tAyf3A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e3pch-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:42:10 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8ea828e2415so769342b3a.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 14:42:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374529; x=1797979329; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MvvM1JH/LvyI+I9H1RBLtiJJ+sJXf6g9zPKlzKdi0jE=;
 b=ERisJzC7nGMgNAxoMSQ3fjTlotlWWktG5ijBKVLsudwemx9rDInYsQBu+W2djhiI2z
 eyASGKtZK2+Wj330Np7MRxc/DeHjaeBSQ7xbgIob03QqaQ68aNIjyFk2NRd8/RTXonoz
 4t8RAyHFlqE0QvDIcfU+0qGKff3pM2TDURjKmnkjaMLnLI1JnOaJepzH5jaFiTgwhu8m
 xFA8waGzTX1BuAuq/k12VKX/EX9cWUokTNM9TJcNwfuzjVLaqGS3juG6jPOdW6K+vs/E
 OFov+It/3VBxGhr04mhhO6qrJ3IuO3YGkZz+7Q+8mXrq1A9pZhULvz1ZzoD64FoiL9s8
 4T6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374529; x=1797979329;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=MvvM1JH/LvyI+I9H1RBLtiJJ+sJXf6g9zPKlzKdi0jE=;
 b=AYKfCqtLDjbHxGJUGZSWvynHdfdX8SsuELCDiyFW4nzGod4386ErEe4saROJp7fAhD
 xPunX/7deGBsCVQAu1n2ehP/Kra43Pf+Zd4uyx8+LO5QgoKALnYgvB1/Yei2BGLsl/lo
 cqz2R0XH9p6UJ6+2I1HNErIKdW1F9U23sn0LnD3Y4Kv6PcfkkAT9A5dgOkuHAfzruP5s
 nkim2IxXij5HAk4RG6Dbo4Qm8fZ376aEdf9ch7TOcihO6BSobEGRNjm26QF8ki0zYDWr
 Nn4W1803ilRZ3xLbQ9yRoVRqnGSZWklN6uz9N29MYrPTfRMzeEvip1WaIQeqyyhQRADU
 o1bQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFAxlvVtwIos4xJ+m5MLeLNBdY+iZyraJPSqg2zSFvFtONvqwgzUrLPuefb4SUZfvAx06ViuU84WFtc@nongnu.org
X-Gm-Message-State: AB4q+uEwb2bv6h2408bLJU8XHUbXOiDAngvm0fdLzs7wVrJ9lDooV8PX
 a7g8N30t46dr558P165zGPrKVWQU7KDYU72R9HTXO8UprGSxqxoiZblrDZf2a2+JiUiIYdRTS83
 3eNZLOq+IumpNrQl9r6PmDMdYtvVe82ooxzUzYTYXtIuvpvrjPRigcLGN/KKSyMJtCg==
X-Gm-Gg: AZFdTZf6M7Gb/nBmCeuSJuW0RZPkxrlg1s5rTcmVtjjYOKxZ5b5ThRbtjGcwxJz+I6W
 CE4L5lR/rvwKyAzOAZAsr6AsTwV8eM19j1m5juoEwU59guWSlasr5r6TIZ0SDwYThHoQzZrrHBt
 Ix9hb/074xEZGDfh+toO70fjrRV6xzIRb59sIDt1EbvAsVv/jk98kUNXs3ec4xUwkQuCp9mInqZ
 XN1YtQnoiwz238TNwDzy3QSSa+SujYBiVN5K17FP8Fl3fFHDBaVIBbZPwEtbECE1B8KWLI9wnSK
 ka+wlWxxy/RpqMd0meu+ru+4taSXzSv6XBAzjsoLhTqQE+R9fJ5Rsvner6OAMvsXw5r6R9riPIn
 cZ2GrQgm3bEKkLcQpbBp0x4CSubcWpLX796+kTRDU+xWoNPUZq8n4srnrei2sBCeRs3vqyPulNu
 MY6ovgwAv6lwaOXxM2742wY9GRCC4VvDFYkGY6hca1Szg=
X-Received: by 2002:a05:6a00:3d44:b0:8e0:b503:ad94 with SMTP id
 d2e1a72fcca58-8f09f022e26mr234935b3a.1.1797374529283; 
 Tue, 15 Dec 2026 14:42:09 -0800 (PST)
X-Received: by 2002:a05:6a00:3d44:b0:8e0:b503:ad94 with SMTP id
 d2e1a72fcca58-8f09f022e26mr234911b3a.1.1797374528751; 
 Tue, 15 Dec 2026 14:42:08 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703a0esm3319985b3a.17.2026.12.15.14.42.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 14:42:08 -0800 (PST)
Message-ID: <0ace4123-18e2-4fac-a56e-4f1720416341@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:42:08 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 v2 08/10] target/hexagon: count HLX PMU events
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
 <20261212160952.1363423-9-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261212160952.1363423-9-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXxQT3jJVQv95A
 2UF7kjwxjPIxlAEhDs9jivRhlHkk7dr2xdLyn1NgwBvDY9a0OssdcNxU/Hg07fZYDEYj8whZuRj
 tgFXKbFz0CBb3CNHvtG7o9sP2JZYhU0=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21c242 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=-E7c91LyCGbGGt_XuBEA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=zZCYzV9kfG8A:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: ZNpNjYbwZf7DTXXWTi9I-uDsXkm9dxiS
X-Proofpoint-GUID: ZNpNjYbwZf7DTXXWTi9I-uDsXkm9dxiS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX3XToziBPHsHt
 lzJFKwo94+/G9Dtv0SXMLqJyeqpfssMtyZhKznQehYt/6I4TkiBmpoAQCtvU6F1OHn+smEWP1vn
 f+S6kuM6DItVKXqFllvrMryvaFApi2J3iD5RsIFZqlFTwZOx+blxDvsTnP/A7r5Z+feiZvqPq2H
 hutHMTCQSAuDMF9CxY34QopKAwhhJ7LU1sTWn1fj3DKCMEZOgeTK7Kk6480aMSLJNlxChYHsizf
 lJrk7PXBRsIEWUW2NQn8tuldqKMzL8n2ugmu+VpRhiciqTXJMKKFSf1tX89fwxokHYJ4iqokiqI
 D3nk+Bd0gSMCW8iOTBdogo2eom+KRLaMvw4pIYriksQIavPcFiix34VU/7LzPVVXHAq64G6PliH
 4qRASrQXOY6dVbptkoSzkaWd3ag71iVjvySVLuPk+cQW3YvkdiCgKMMiScF2mEVOSQG8B0IKST7
 5NRNA4VVhlZV/y6RKbg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/2026 8:09 AM, Brian Cain wrote:
> Count HLX packets, the use of the HLX execution slots, and HLX vector
> loads and stores.  The slot events are derived from the instruction
> attributes: the slot each HLX instruction is restricted to.  The load
> and store events count in units of one HVX-sized beat, as the reference
> simulator does, so each HLX vector access adds
> HLX_VEC_SIZE_BYTES / HLX_PMU_BEAT_BYTES to them.
> 
> Packets with HLX memory accesses also flush the pending tallies first,
> as they can fault.
> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  target/hexagon/cpu.h        |  8 +++++++-
>  target/hexagon/pmu.h        | 25 ++++++++++++++++++++++++-
>  target/hexagon/cpu_helper.c | 19 +++++++++++++++++++
>  target/hexagon/translate.c  | 21 +++++++++++++++++++++
>  4 files changed, 71 insertions(+), 2 deletions(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>


