Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CEF606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpArtk8d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g1UVKGIZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc5Zm-0001xs-Tr; Fri, 11 Dec 2026 13:42:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc5Zl-0001xJ-7C
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 13:42:37 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc5Zj-0005lE-Ae
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 13:42:36 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBI7owr576590
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 18:42:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ZatubOBo32k9HnqNIqVJtEm6BAyKOZk6Jc5iaboXZHk=; b=dpArtk8d94B5AeDz
 rXl4kN7UaID61s/x1MWGaNbr+sy6RuhPVq2I3E94AS+XMwMYqt2oX022WZ8Ddg5t
 uK3rRP2q2yh5c4Yr0/0Oxy1UBQnR7HuIPgl7ZVUp/gYSTAd64Fh6qPiDaIMRXvOM
 XIIxVro4Kzvm5AMOb8OF4xhac5D1OYXusAJuXnO9QhGAH9plhHooV5XjvY1eNdig
 ceZzeSoPMaZ1hW5eGlfPRiimjf/e0uviYcrIcm+gTV0zGw6o2wBVjJC19EARx42w
 GR5uEiJ0UikP7Of2kqy1Y4VvaP2LMzM0CWkCW83V6vYoPLR/O9y62CzxK1ye7N6R
 pNUFPA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp6br42u-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 18:42:33 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7d57f6ea49bso351924137.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 10:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797014552; x=1797619352; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZatubOBo32k9HnqNIqVJtEm6BAyKOZk6Jc5iaboXZHk=;
 b=g1UVKGIZ3hnoMwjQ6vvfQF2UqnTIvrzBvJWRljyEWIdDz9zfjN3ylY4wcxL5vkxl9t
 JnlDO8ltbwCXXhZ+TG3BYYdnTfENESCpg1eRtbcRDh6e8s8qAXnD5HHD3yfp595ILWeV
 8rbg0shAS6KgbKfxG1QpmvY0E/+gPHO0QGsq5dYU8oJZKInI8EPPcagtjpoEyrhD8hXJ
 qTXWbuIQV8SbuIsUngskxnZDSq+U4JKfNlE/blPRNH2I9eptVrj+PkTxC0B6znscg8Wk
 F2Wj0S7QC9YcpCawUSQ22ZRT+m/bfbxKzvB4v5bTEZNnjxGqgU9aC0WyMpDyIyAkeV6J
 +uWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014552; x=1797619352;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZatubOBo32k9HnqNIqVJtEm6BAyKOZk6Jc5iaboXZHk=;
 b=aKcLV0bzy0Sm7vzihBX21pPBFpaLFVZTyP4nN4MxlOKI51zJvz7Lsmtdfd6FW0zV0O
 z5v0ZgUcvWW5KiqR4qs+bCI7avwDqbNy5v4Bemm9M00Gd2gU1KPyULjdL5Z+TxxyG2K2
 SiziGNEb9RfFJeY4hi6iuu1U+Q55EHXxnEaLe2LO292ugyXw/GFfOmSdfN7BBBoeiXW2
 e0ECXBuGOUaMHZeJ6Q7zsv7m9H1WDncUfRh3SGTDiDJK/a8o6JBDBXimD0JrVzsuYaSm
 i6yVR1qarOFKbTv8su1fZ0mIGWtav8SuQEQDo3fVFS6lE60+Tm6Ps3ZV//lzvucFk1ZR
 of7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFCJoI3XFfNeIgRdpCpGtLlZ6Fd75ARFTf61vYQV2uTv6MqMTCbxNPNfbOwKRS2vFq9vGwIkYAbyhOT@nongnu.org
X-Gm-Message-State: AB4q+uHYitR7zl+CjdkFyQUZC1MDXXWXqjoB6aFn6q6E1Gp9EaMJHzlV
 ERDV5NJ41aZ+Nci1jeNvHv+2aFvF/1k0qNrJTqmoFrseTs6G+LkoCPgsHOdRZhvHu6AR93q51fB
 5Iam+/aOeHRwu/9YUsNDc8/kMcsuIz0mTS6U2ihvLFDfslnjKIzAqN1Wldg==
X-Gm-Gg: AZFdTZeaTYd4YbHvEoBzB30k8Rlb9u7Od2vAtVdgPbMrFtoNsKEvYYf0lIc0bN8g5Wj
 05U6Rnk8QNYUOy+vxhfsI2dK6QeiLsEDUkLmjRXeQTbj/M+bbgHfF2l8apTmt8ot8mWCWDs/3gB
 B8kjiB2hiFwUy31dPijsgJk6HWD6HcqGozJWc57/4f4KNYzNHedOJcJXyal4P4TVXHP8zd1/sOB
 nrWKSMjTDeBAUFSaaa34F7YlcrY/yx1PZlp6gSHiLZynHVTLbEblQNgCzbEFBQx+T1A/YzReohM
 4ppuukzUV6LE7YOn5WHWW06JuzjrolCohhsuqBMmF8ZRi/L2lKHJKoQMR1fdQwNPila1uILZDi5
 pSC02MglhiYHfDIwTXcbq/lk9CGXCbUD6OiRfE8qaqCscqGXs8XK80Jils9+LXA9WOWVE381+8e
 tgfT71MU2xHyE42TNEAA==
X-Received: by 2002:a05:6102:f9b:b0:7cc:2daa:90ee with SMTP id
 ada2fe7eead31-7db7327e3e2mr2891670137.15.1797014551612; 
 Fri, 11 Dec 2026 10:42:31 -0800 (PST)
X-Received: by 2002:a05:6102:f9b:b0:7cc:2daa:90ee with SMTP id
 ada2fe7eead31-7db7327e3e2mr2891643137.15.1797014551105; 
 Fri, 11 Dec 2026 10:42:31 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e33f5f8b90sm7074069f8f.1.2026.12.11.10.42.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 10:42:30 -0800 (PST)
Message-ID: <3db9b916-1585-4ea2-b629-9c5c045bf2f3@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:42:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] hex queue
Content-Language: en-US
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org,
 richard.henderson@linaro.org, peter.maydell@linaro.org,
 Michael Tokarev <mjt@tls.msk.ru>
References: <20261211135032.2476527-1-brian.cain@oss.qualcomm.com>
 <3f2a7730-5af6-4f65-9213-2e4df2f7d3e1@oss.qualcomm.com>
 <fe3ea855-9617-49ee-ae25-208953b24a4a@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <fe3ea855-9617-49ee-ae25-208953b24a4a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=EutHPicA c=1 sm=1 tr=0 ts=6b1c4419 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=ID6ng7r3AAAA:8 a=KKAkSRfTAAAA:8
 a=69wJf7TsAAAA:8 a=7bfUXtVWsH4byUCre6oA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=AkheI1RvQwOzcTXhi5f4:22 a=cvBusfyB2V15izCimMoJ:22
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfXxZUhYWElF8dx
 xUcKJwp+gavCry6oL31wul2UZgIsypm0acMba8+8/jNSuHXfA/9fKVZih7sUxBYmssXiVMZ2BQf
 dVx5ceUQWAOcXLUFUygez9mSIC5DfyT4s0oJsr5wECUUaoImWdMPaELJAQMWqmj8soVdW1cuzPp
 h/AWH7UBaj3enB/Ot5jjZFcQblaJ0bJMA8AlrEKovYB/sDeK23R/3YKQN3I36OzFLA3TFEtdM49
 1eVDrv6UO41isKhaKbgqSrXmq9yg+Go5RYrDUX/Ch2qqseDUYkABcrdoftgWQdvZK3CSdcmixVB
 /fbKoaKgvIzmv6oZDt/ebhdnQDNIhUOJrPzPzxUnJv7oZtV4GodQmyHDzuw/thiFZDlG2IxHGqb
 XAZmCGCBOoUQ+6mv5dCN+9GcacrwhUdDZ4ZKExKe8PGExQ607LQrCzWBgPFjo7uEvnlsY+3IivP
 aNcfIshxmES4WvyGlaw==
X-Proofpoint-GUID: JhZQGoXKJbVZXUY5HWKFq_eFdF0qWCFJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfX9GcAOTiNOsoJ
 sh6IL6ZavCh2Zn4NCx9E6zw+HGfAUum/z0cMgJ64G0pY9DU4Xvh6QThSz65U9yDEQlTkToUjzPy
 2WNw2Skf0jUJQ2tTKlThumdEbAq5rS0=
X-Proofpoint-ORIG-GUID: JhZQGoXKJbVZXUY5HWKFq_eFdF0qWCFJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 phishscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110074
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/26 16:45, Brian Cain wrote:
> 
> On 12/11/2026 9:17 AM, Philippe Mathieu-Daudé wrote:
>> On 11/12/26 14:50, Brian Cain wrote:
>>> The following changes since commit 
>>> 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746:
>>>
>>>    Update version for v11.2.0-rc4 release (2026-12-11 07:06:08 +1100)
>>>
>>> are available in the Git repository at:
>>>
>>>    https://github.com/qualcomm/qemu tags/pull-hex-20261211
>>>
>>> for you to fetch changes up to 4e5e5c2ff594b96ea6580e240f828e86929612de:
>>>
>>>    target/hexagon: make SSR.CFI writable from v83 (2026-12-11 
>>> 05:47:59 -0800)
>>>
>>> ----------------------------------------------------------------
>>> hexagon: fix for CFI SSR.CFI mask
>>
>> See https://lore.kernel.org/qemu-devel/ 
>> bfcf23d9-9161-4c82-9941-5847b0e1b9ad@linaro.org/
>>
>> Looking at git history, only security fixes are accepted after rc3,
>> and only critical security fixes after rc4 (reaching rc4 is already
>> exeptional, per https://wiki.qemu.org/Planning/ after rc3
>> "Release, or tag rc4 if needed").
> 
> I see - that makes sense.  Thanks for pointing it out.
> 
> I'll propose it for -stable, then it could end up in an 11.2.1 release?

Yes, include "Cc: qemu-stable@nongnu.org" in commit description,
this is what Michael look for when preparing stable releases.

> 
>>
>>> ----------------------------------------------------------------
>>> Brian Cain (1):
>>>        target/hexagon: make SSR.CFI writable from v83
>>>
>>>   target/hexagon/gen_tcg_sys.h | 7 +++++--
>>>   target/hexagon/genptr.c      | 3 +++
>>>   2 files changed, 8 insertions(+), 2 deletions(-)
>>
> 


