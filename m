Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB05606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nULUvm/p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BCqUvoLh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdbDJ-0000sS-3y; Tue, 15 Dec 2026 17:41:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdbDG-0000lh-5G
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:41:38 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdbDE-00020X-Dc
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:41:37 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLH9rZ109448
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:41:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 dPHiIUCAmfQYRxFdgleJV4johuMxRmecydxaALvAKew=; b=nULUvm/pAMdI0oSh
 k0dgrdtEjMUnqnYM31xf6ba/02oleEsNLdXw0iy5sqW9YTv73mWdXuCwPFt7FNZa
 TZdQYqzW8/wgmIbVnoOtboMHFexDx+vvL08V06woZyUy0xhHD1YZyXA4YiUyZs0w
 2EeL96GkUNqWr2vm9To4xBeZp0RnPHSYYyXv9JyT/ibQAMOlDb7nIe0HAVz8woex
 /FwQkGb0X3s02HuiXJmjnZHqSGM1k65OSXYY1ZS9ZGEaIKBwfaxFVHvc48gCBp7T
 FyApEINQZ1MF7cQKwEFBgRirmqSF0V/QkknEDvRsx0GEnvO5sacGskKxaWvaaAF/
 fKcLzQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e3paf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:41:34 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b8eb2422e2so1183874a91.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 14:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374494; x=1797979294; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dPHiIUCAmfQYRxFdgleJV4johuMxRmecydxaALvAKew=;
 b=BCqUvoLhlKcvxvKygUwsBIOWY+kfr+k7LWJ48zCHKcjm9RdZfWFEntXx3LyP4Doc4T
 odR/UVfHhyJk3iKAdXBYKCXTH4hn37H3t5jwHMoOEPdDMjc9X6ZuMyTynMZnjqa+7KtN
 4fxCb9drX/e848OHXujLEavTVsFOGJH0xF0OiQGmjBA0dRNqnR7F43YhUPQD+oub7UIN
 9W6Y9GO1fhfY7455uNNEe/KMJ+c7gPejCeLeBCWfLw48fzBb70UKJnCMoRYGz5CYkKxh
 +DFF25cU/XSMunZmAcOz5KBe9A+4ziKeDB31R/yY28aGWxLaOh+Wmtsrg5ItYh7ON1s2
 8HQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374494; x=1797979294;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dPHiIUCAmfQYRxFdgleJV4johuMxRmecydxaALvAKew=;
 b=LbU0x16TMn9MjpJKCW/PBTVCMcR4vFuY6Q+IypdfzNHemS+Oc3OGD3VJ3Ftb9zvJ8z
 RlckgIpK24pN8C3JVyHQUm3ooBg1p6rg+2eZSAPaweaJJjs3AAwkEQbnOyJsQBPmulFU
 +hCsyRqVJiFBOeutIkWMnp2R0W0zETERyuq/lVgT58Nu1LR5lMP9UOYHR6+3yu8a4Cid
 /8m1lp2N+ghldNzUBDTV3iLk7wwG2PoKqy28HNfLnVr3/fZQMj1qPEp09I2IhMPVO4Jf
 UhwpPf0B+KvZnDZbcxsmBZmnnnDrzADZFOJ1o5MYiArHfcv4KJ6A2nQlQhqjf6oKyS5Z
 g/Qw==
X-Forwarded-Encrypted: i=1;
 AL+hErGbDjLa8YoVYXkzKlZ9KOtD4y69Vziu0Rlo0mJlVmrgQTd0zLdJkLEDMm/Gu2ebW9shsqxs0pJ743up@nongnu.org
X-Gm-Message-State: AB4q+uF8vZAC03qVWj+hBpjlwSPTuuovHZTmfE/4iHXfnolqTXKtuEHI
 KHccSsBPJJBm26prckdCVZXrEjuyVSEYV+ZSmCwFcFaM+ntG3oE7NuoofgsP12tT59AsJXh/rKG
 FU1AHLLSdGkDNyYRvpu85tGIax9WMJcXfiXeaS5kUSxKACuNaUZLN4EPYpw==
X-Gm-Gg: AZFdTZctOXTN0rzY+6ujLIq/95TohgPL2fBnX3k/v3aCQnRuwbZWDVKUlyEnu+dTUQz
 FM31o76sA14MwGkATVcNT8axjx0gSiyJ6TMCkIhsPmEVD4BPVVb6VwfM69c/nS0pZeYl5tz2RIA
 vxQ6X3I8WMh1T6WDHu/vH8WdPGEmg+pBPy75tKoFNy41dOcTGBdkYkQygZLQpPdStzF50vdkBvq
 loaVjY+UgEt/7nKoz/umjzN77WutQbSeoDRlw7ordI8OFu+7P0duGf969247sQ0N/fZgRbRZwe0
 3LHlLTApJs7Suwl0V0/fwSmcmwdM09BHTBQeR356Y9tvsVtwemB+BTzGy8/k3lq2xnDgOpEmdCg
 u5eBpBf0quEllirU2lBCoek0veX60CPzJ69KWGRF0yMIURMzxedW2uqd0nFzlN3/EhEuuJ+ohyz
 a2hGiQTuzZycYXaWd4EhK3N7qaj0kopW46yFkLPx8BUk4=
X-Received: by 2002:a17:90b:17cb:b0:3ac:bc3d:6fe8 with SMTP id
 98e67ed59e1d1-3b94c940a71mr77682a91.34.1797374493506; 
 Tue, 15 Dec 2026 14:41:33 -0800 (PST)
X-Received: by 2002:a17:90b:17cb:b0:3ac:bc3d:6fe8 with SMTP id
 98e67ed59e1d1-3b94c940a71mr77663a91.34.1797374493021; 
 Tue, 15 Dec 2026 14:41:33 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509cc6a8esm29469375ad.61.2026.12.15.14.41.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 14:41:32 -0800 (PST)
Message-ID: <32b6f41d-7633-426b-806f-501cf79e791c@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:41:32 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 v2 05/10] target/hexagon: count scalar PMU events
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
 <20261212160952.1363423-6-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261212160952.1363423-6-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXxmm3GFLRzvE0
 ogRdadbJ4Jx5F8UEgf4WN6XEqnt3WBoJPI7HHaqP84pVgGbRRhQxDRHWyQfwfIvNgdRT/xip3Nm
 rDoT92jZKOvtWplyC1bfbGJKpL27FZ8=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21c21e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=B9pUu7OAlQH37BrcRP4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: js6kI2SbOEB50LEPHuDF4cWcPV4MKCAH
X-Proofpoint-GUID: js6kI2SbOEB50LEPHuDF4cWcPV4MKCAH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXw9ZAv6uwqyGb
 DfATfANp+6Zjx/aimWTgZuEf85+oGeAhrqU8mJLGpBKyArOucVMTVqlwgj7uxsk60Q16Mo6wEYM
 XMFLzwK9toP28+MY0sE/XbUyEKJ2hskmfUodzZStiryDPhi/4HDo1z7U1Txmeao+5PWjM9uw65Q
 qnk+Xu5dqBH2GUE3f12IPd733GRjhs4gy1g+c5x7u5+I5/Wy6YnCcqMx8vd8xBVw1DtkqI37FRM
 lY8RPG5CuV/7WXi8sYrSmDr3E0KtbHK/Ktxv/gAXTzNmnLCkX1fyr3Llyq2x6R7lyRGGYBncyJV
 Lr+8LGjfRJCuxwE7FdUL0G7s6OWlY3P4cDovBJCQ4RKxtvYjKh68nP9gRV+g545AMMfrh4DGxOq
 WLmmXTAnpT2dCA+MDaDwci9201gtRnf0NRkcmSiRRtnnPmMDsO+D1esTNCWpcxzJSkPz6Waix8x
 5NhFJyFGqQqSs07BdCg==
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
> Count the events that come from scalar packet decode and commit, such as
> committed packets, loads and stores.  Counting is gated by SYSCFG.PM,
> which is part of the TB flags, so that a guest that hasn't enabled the
> PMU generates no counting code.
> 
> The per-packet counts are known at translation time, so packet commit
> only accumulates them in the DisasContext and gen_pmu_flush() adds them
> to the vCPU's tallies, once per event.  It does so at the places where
> the tallies can be observed or the translation block can be left:
> translation block exits, exceptions, packets that access PMU registers
> and packets that can fault.  The tallies are migrated with the CPU.
> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  target/hexagon/cpu.h        |  36 +++++++++++
>  target/hexagon/pmu.h        |  53 +++++++++++++++-
>  target/hexagon/translate.h  |  11 ++++
>  target/hexagon/cpu.c        |   6 ++
>  target/hexagon/cpu_helper.c |  50 +++++++++++++++
>  target/hexagon/machine.c    |  14 ++++-
>  target/hexagon/translate.c  | 117 ++++++++++++++++++++++++++++++++++++
>  7 files changed, 285 insertions(+), 2 deletions(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

