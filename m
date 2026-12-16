Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959DB606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ah7T2kkK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZM5gQei1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdtbC-0004l3-C1; Wed, 16 Dec 2026 13:19:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdtb9-0004jb-Ju
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:19:31 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdtb6-0007nd-MP
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:19:30 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGFopbU2893185
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:19:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 UX7yZTnFi3QXWgguWQz1Fo/F7gQnztrjIoBbRRyj7OY=; b=Ah7T2kkKVjfbZaRb
 bbRrHA0MCwxmqpQJVreoGD2ZTolkf6yzfBZfRA53BeHdMP4Fhe6pdEqf2YFqdyQT
 nUzaz9pdeM+v+mWViINzvF8AwdJRHeb6VDj/X+zK7ilUCZjrWeSpefkEniXF6tmg
 0vHFhjtn3ATDi7JNZ1yeY4vmGX+49PlAcLUG7atme0xTuedvsK38ZC+P5NSHFq4M
 pNs4iAteok0xuzh+zlSb/wwD8DIqLcYBMPi3i5OPPvNFj0feMawZdR4y8KdtVoGN
 vj9EbxXYfqEHbDxx60rddjQTje2+cmTbb52RIcAFscpeblcB9VSQdyaDBmH6YksU
 nQz3LA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cs2d8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:19:25 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso2599569eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 10:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797445165; x=1798049965; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=UX7yZTnFi3QXWgguWQz1Fo/F7gQnztrjIoBbRRyj7OY=;
 b=ZM5gQei1sGcFY4raOO6g4aava7KsYaWnz5R4/9ZcJ+NfVPK3KzHS/3KLxHj3ZT2vi1
 RbzEZGNrncJ7FYI/PrIl59Z5NG7z9ciUzWKk8FCjs9OswZlUodn//xwuY/b3plI+i+m2
 2h0zXKgxe04JlEm5ETUCvF7ZiNHOipAkMhLPVRC/fTXcUE9E8b0xEmVEUti1waNwvT+J
 p5B7CCFIbuzKah+T5I0ptQAw2BXgEFiT1qNpXo29NRnUNl7IQ8jGTly4Q7La9/mucYeI
 oEVtBnH1M2+lomDSjniy7ltp3ZaDvUlf6e7eyKj15JEAf9qRRarlYFCUxiNSGp8+Sx+s
 2Vzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445165; x=1798049965;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UX7yZTnFi3QXWgguWQz1Fo/F7gQnztrjIoBbRRyj7OY=;
 b=wmrBBXpcSZcVB0l0mAPYsvr8IRZ10ZKhLkbsfYWXELsE0apzjWowvGDZBxfGbrZrL2
 WsEElvDaBUk6vjeLQsjiJT8eAV8wVjtyEw4PiIPvwHH16CY2Jnoj03mRmbetblftdOps
 JkLV3LCWWL8s58Fs+BJwqt3ZoY1xwTIJ11usroq3ZY+5Tq5YHBr9djQNnn+8pIPKGUqZ
 Ayuw09Mj5ibu/MMlhJdeXNhhDLZZJo68H6vHkko6/JZkwcQpxAuulLANHJuVFtZA1RRv
 /Mf4NOVGBY/yQCjyukooXPIhFQtG4AgC81GJ224bRqDfudsBdJS6NAW24mmGJQQ3qyDF
 MMXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEporGCr8EZ4PUrdBnIL/TaWRBpqGaPIruF1b5vfAz6OB/4iyQJGI8hEST9ft9mkX3R+fwRmIfOC0MC@nongnu.org
X-Gm-Message-State: AB4q+uFhaCg3+3dMWbGmbNmX0FmfMBDECjTpMktVQ0Ec4x60aV9fU69d
 BhyaJJC+fdGMjYdxhP1DLOXuct4KS27DbvgtAUplhN51SRQl0qAyleDedWK4owu1qLRVKl3AFnk
 09fsjSHSmt2JIqsM1jR8qIsry42FmRXe89FPxEBcOYkMBdZPnFB3iFCSw6A==
X-Gm-Gg: AZFdTZcQTi1krek08zYUzNQUNJkbsYvEcin4RJKm80JFjsVZ9KyUqV5tKSuCKxR1zfS
 xt3YdktYjQS2zwjvT0pQPPku3tfEevRYYyfshuaoJt0NgEgMyJoG8J8IdVLRkPp4rXrmcwYOYb+
 lzK6zMpKL3x9uY5fGw7At7Vc4jsEp150JDEuNuMY/+zIE8iNLmBg9Yflc0+N2dGOEJIl+0FqL2x
 Xje2B33IKKdy2cWG277rLe0/O6997w8qXoUIHOR27UFxdeRFL0994r9DzktB6tWZAhcxyO0wjcR
 CSKBAaBOsIhV+wNxMM5uUvNDC8KcFkQ+Tu/FFN3MLV4uuaFjsKYzOVO3ceqESzKTMv8du72V4wr
 mfE6oOsItwuLrqrjxV6fr76YLyGIexEfJfSSDww6s6JdfGZ7URH8CEFizSNsm/C3IikqK4HVfBB
 443D9tD2dKeXyYcax0EUHjT3oOz24VXQH0usN2Ep0YiHfP00u18HB4hQ==
X-Received: by 2002:a05:7300:3241:b0:386:b745:ac60 with SMTP id
 5a478bee46e88-38a542d93c5mr5174129eec.18.1797445164726; 
 Wed, 16 Dec 2026 10:19:24 -0800 (PST)
X-Received: by 2002:a05:7300:3241:b0:386:b745:ac60 with SMTP id
 5a478bee46e88-38a542d93c5mr5174100eec.18.1797445164185; 
 Wed, 16 Dec 2026 10:19:24 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm13564654eec.7.2026.12.16.10.19.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 10:19:23 -0800 (PST)
Message-ID: <f385b3bc-3f52-4cf1-bf3a-1862970c5b57@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:19:22 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 35/49] include: remove QEMU_ARCH_nnn constants
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: Markus Armbruster <armbru@redhat.com>,
 Yonggang Luo <luoyonggang@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261216154249.1633998-1-berrange@redhat.com>
 <20261216154249.1633998-36-berrange@redhat.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216154249.1633998-36-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22d62d cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=20KFwNOVAAAA:8 a=KUP5q20hMAN_9f8hrBcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3MiBTYWx0ZWRfX883SMWGLMtfT
 20pzdEX0iD9cTpbxFA3lv8N4Yyq/yxIs2Y7kHrAjdtmW+qKN9hOuA8dCB1cnt5ZQ2iPvAvg2H63
 X3Mc6nV8tog/nuSbq3ChnlbY5atAX18=
X-Proofpoint-ORIG-GUID: kXj1AGYI1Aob9fK1zoJAmzdKXccxKdOd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3MiBTYWx0ZWRfX6+jnL0UemRoh
 f8vBsWuHF+mDvnm1yCJLUq2qVH1Hf0Mis5ZzIeLx/lyj8E2gz7xtGFetGjH1NMZ9+vjsZhlx40/
 NYFViHbt2guEpuGasZmL95BlR3E8cFDlZg7VmS4vf8Yne34RHcWJp/lwqoytk34ZrkZQZezVnIx
 y7pWOCgBO+8s/ql3kEnGwvI6ELfD9mLANjhcvrTe3EB2sziPYA5jkRg08zlxxC1+UARewWRfW9S
 i+i5e+uE1eBZsfXK0YAe2YdP432kWmPyf3D7xyigijl/fY/yp9pqQ68gbCx7sHw1PvYpn3FoOa3
 Qb/Psp0h2T+EpfFg9TKM5wUL3Kpu9B+lZU1SdSa6G9wJnra/e2uEDMCMUIr9st3XDYnjdEcCle8
 QDXUxEgSMwLuBEYsIUUgN4MNLnfWxspOvHaZs/EQsF4iwU5Y43CMB02bB0WK+tddFJynD8AXI8/
 NIWw+tEFZ8vv3aahQow==
X-Proofpoint-GUID: kXj1AGYI1Aob9fK1zoJAmzdKXccxKdOd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160072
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

On 12/16/2026 7:42 AM, Daniel P. Berrangé wrote:
> The QEMU_ARCH_nnn constants define bits that match one, or more,
> of the SYS_EMU_TARGET_nnn enum constants.
> 
> The combining of multiple targets into one arch is confusing due
> to overlapping naming. eg SYS_EMU_TARGET_ARM covers only 32-bit
> ARM, but QEMU_ARCH_ARM covers both 32-bit and 64-bit ARM.
> 
> Eliminate all the constants are just provide a "QEMU_ARCH(name)"
> macro that converts a single SYS_EMU_TARGET_nnn name into a bit.
> 
> For brevity in usage, QEMU_ARCH just takes the bare arch name
> ie
> 
>      QEMU_ARCH(AARCH64)
> 
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>  hmp-commands-info.hx            | 16 +++++++-------
>  hmp-commands.hx                 |  6 +++---
>  include/qemu/base-arch-defs.h   | 37 +++------------------------------
>  include/qemu/target-info.h      |  2 +-
>  include/qom/object_interfaces.h |  2 +-
>  monitor/monitor-hmp-internal.h  |  2 +-
>  qemu-options.hx                 | 34 +++++++++++++++---------------
>  system/qdev-monitor.c           | 29 +++++++++++++-------------
>  8 files changed, 49 insertions(+), 79 deletions(-)
> 

I understand the approach here, but there is one important detail IMHO.

When people will add .targets, because of this macro, they can't benefit
from autocompletion. One advantage is typing:
QEMU_ARCH_<tab> and seeing the list.
It also breaks the jump to definition.
In general, I try to avoid macros taking partial identifiers, as they
break the human workflow and tools.

Because we do this change to ease user life, we would be better to make
it really easier.

Thus, I would still be in favor to keep this concrete enum.
The only cost is one extra enum in the codebase, but benefit is clarity
and compatibility with developer tools and workflow.
You can add a static check on value of SYS_EMU_TARGET_MAX in case you
want to ensure people update this enum when a new target will be added.

Regards,
Pierrick

