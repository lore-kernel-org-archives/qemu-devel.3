Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F5B606A32D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=moZRLRvH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBgT4owS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdbDn-00020d-1g; Tue, 15 Dec 2026 17:42:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdbDi-0001vu-Uv
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:42:07 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdbDh-00021K-F4
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:42:06 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGtFI1009484
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:42:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 14UB6uilcJPLxYAVT+HtrSgw0KbCaITaZgsVyUfAmXA=; b=moZRLRvHH7Z15Sk0
 x4H1zbRWxGOQ7VYuQ3IwNqj6IX+cAT18hDhJF0NzrVr9ump/Wlmd58AJ7r4uEMUt
 /mgm/918XmrJnoz8WUFUw2vNAg/99LPQvO/QwyZYzt1CkyLpe2woFL+UHsnOpAzz
 6HAeTIr1oQwRq2J5TgrV6n55lFKiFI6hapMaUe6II07FkxrjHujz06L1Pj/zJxgS
 7ZrfssdkDOG22vRsD8yO8CetLmoworTl0uPStFfKdQqwfYOw/mWvr/3/o3HnkQmx
 rM/xnAEAhCvwbQGSTK/X0+7+ldQwmAq+KJDvIKHUaNmgc1kOr2Uxxml72D7nElYq
 8cCLlQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8sq2w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:42:03 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b7f8421792so943069a91.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 14:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374523; x=1797979323; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=14UB6uilcJPLxYAVT+HtrSgw0KbCaITaZgsVyUfAmXA=;
 b=MBgT4owS3ehscVQ80G6PITGzQoVi/Wuk3ndnqDCaoIpQYfNgyGePIdmepO1FG1G17O
 ePxd6GxaZWVVXdoQ8E/SoX7di2hVMtZzbrVHLbLpaAB8e7tCtSJd8rpxP/PXVE7TNCty
 JHbD0ZE79nh0wvEgzcVn0O6j65xgdbaYpny5WVkrSyvhrlIc4q5nS5d++OabBQOS8cVG
 j1u+Ct04kAm6z+Ux5OketdFMH/xeP3bUoJeDPhRTTD/Vf4PhQLFYmAnH50kTLrPGSSXC
 rOxv6f8yJLDtGldaxUQuq350u2eeATMYVFAm6NIb5AK2R4kgXAqsplJfdkaExKqOLFPS
 777w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374523; x=1797979323;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=14UB6uilcJPLxYAVT+HtrSgw0KbCaITaZgsVyUfAmXA=;
 b=qyNKbRC8g8qWhAGrjNX/IONlsoFYisO20rp7gTDxJNBoKWUYy1Gqe3lvI49x7id1z+
 RU4zyiWnWFTtFWeNmcM+23ULkoYLOZ/au3k3higNON2Yt/R5zdQ8KcScfppbp9GEEWKm
 OLFbw6CbgDTD0wQ1VJJbiSigqpJePt2dnFuBrX4OyobFI844ArODni12HOO/Q5ENqQbp
 GdY5/0yAaN2I2luv1FfSTSuNBMbgCrXYAmiIG0M5mTqTy/QKNoNkVYIn4iKvikn6OqMv
 PqfQqR+WDm02IG1OBfnrHnUtEqDJe0Nuvgaw8cIQSaofq2GO6Z78peR/iJTB2fXvWTxS
 E4Aw==
X-Forwarded-Encrypted: i=1;
 AL+hErG3SOyPpZLU5Q1sfnv4USeWJrCoIxDrLkwGDAwTne7h7wp6Tsk2hIH9sLLvF9HT7qnZPXFouxn38vu/@nongnu.org
X-Gm-Message-State: AB4q+uHAc2Bxx2kw9LwVbb6bv3kAmcW6w6Cefy4/kHjbhqeT0dmaviXY
 RzZ2aEWFVHJDM1dEJvrf6wKVrbxdQUuNP+gdmBT4Q0DwlMQZJjLdpgzvUSxQKakASJ0LCn6gtzL
 NCGZ/0Ugt4M4P03a1Embk4ltIPCmdLbzGYX6YoELNzbB04GcpMM0p3CgVyw==
X-Gm-Gg: AZFdTZex74aHvQpwacqcusMcyKo/UWt+1XgdVhX5Ixs54Qo3YjbE102c7HQXYaGTPZu
 HiDokfdZ0X8K6miwpg6LuVVW6weRd8qLv9GkiE5MKYa6sj7yyYQyNX8RLIdZdFzWlgmyTokGkUX
 kJLcol/6Hnb0U6AnIkGZVTi1KqskG8v9ytejy3z+RQCSTOXwObxd/DG1UlfntP1GwRpW4bvvwb0
 Xhi7e5smFCjG0GRCaHqs/UMnAY7CtXG1ZaKDVmIcPReRJD5ptJ98XQtbEH8OLv781E1SwIUqg+Y
 +B4fNOx9BXsBwJxb5Ffqy5NagekT/OWF+ZgLIaWZ+jCJxcwDlmgItn7fsqUdL4U+baCWz+FDFLW
 6nLxovQ3Q6h2mEQSYjrhYrdYsCCjRrVE0dG7xDrJoSbi9AvpUKMOv52AkBr9YE805s9JQWrJsYs
 r5iyB7ecOJR5zuyS506oA6E/0UKL97s/EZgEjwlODzPxQ=
X-Received: by 2002:a17:90b:2709:b0:3b8:23d1:bb48 with SMTP id
 98e67ed59e1d1-3b94ca1508amr65299a91.49.1797374522710; 
 Tue, 15 Dec 2026 14:42:02 -0800 (PST)
X-Received: by 2002:a17:90b:2709:b0:3b8:23d1:bb48 with SMTP id
 98e67ed59e1d1-3b94ca1508amr65290a91.49.1797374522157; 
 Tue, 15 Dec 2026 14:42:02 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b93531975csm6178646a91.15.2026.12.15.14.42.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 14:42:01 -0800 (PST)
Message-ID: <562dca75-f391-40d8-a0a7-6fe00c60da79@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:42:01 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 v2 07/10] target/hexagon: count HVX PMU events
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
 <20261212160952.1363423-8-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261212160952.1363423-8-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b21c23b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=FnkOlGCY9XmPzcNMZEMA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: F8FIvz97MHJknE9qmydN7TIx7zFuKDhc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXyoiktainySXw
 hZbkk959w9J4+ZeLokYQtIFOEMhjmrQMbOjht/D/msy1IWt1PP9lnLBAW66JvWV3/vb20mVouLc
 1zzZs6P0MM2iMAqwdKxdQDVpakx7f1E=
X-Proofpoint-ORIG-GUID: F8FIvz97MHJknE9qmydN7TIx7zFuKDhc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX6gFB/DfZR3Wd
 LKZ+mjFhmhNrhsD0Y5Ax4lhj0i58bmMOGtdGN/vV1bN6vxylkzPZqCHZWg+x7xcbpxd9d6iIqUL
 j3cUkmZJ1+7mQz2LHqo9ffcVmb1VqbQx21gXoZDi3E6mM8aTHpiX/edntK04/NqYLHjHiIdM4UT
 7OIxMuRGTNd74XV8KbHBgZsgM9cTty+Lol8vEBq7Z1QkgQyOCIL/8WiDNG6BY1hsvOMkB9o6Vn9
 r1jY8q5HrlsznCWzcRIfAfBGANTk93EcmAIdump/nDbdTPdlo8cR9/r6j9sF9VkRW8P6ccY9NBO
 pKR6uABawHVN8wynBqxnomjlIGudymYWpRL8jJqKk3M3dkZZ/jONdujW3yk3aTVg2ZCpoibXmO2
 9JJ70WsFLm4qFR/slRWenKEMgfDTUv9cgguYib81jweDEfg/fMP3J31Z5TEc/lho85ZSq6A3q/R
 9hdMtlVmoRlBJHUMTYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150090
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/2026 8:09 AM, Brian Cain wrote:
> Count HVX packets and the use of the HVX pipes.  The pipe events are
> derived from the instruction attributes of the HVX instructions in a
> packet.  Ops that can run in more than one kind of pipe are not
> attributed to any, because decode can't tell which pipe executes them.
> 
> Packets with HVX loads and stores also flush the pending tallies first,
> as they can fault.
> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  target/hexagon/cpu.h        |  8 +++++++-
>  target/hexagon/pmu.h        | 20 +++++++++++++++++++-
>  target/hexagon/cpu_helper.c | 12 ++++++++++++
>  target/hexagon/translate.c  | 28 ++++++++++++++++++++++++++++
>  4 files changed, 66 insertions(+), 2 deletions(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

