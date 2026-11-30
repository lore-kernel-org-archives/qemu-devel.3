Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21803606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jc2hSMQr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YpEyzoeH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY5Dg-0008Qc-OY; Mon, 30 Nov 2026 12:31:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY5DJ-0008No-3x
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:31:05 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY5DH-0000Gd-Av
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:30:52 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjxcA2556730
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:30:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 JA7qHPfdBLtFS2qBBQt0mfgrbzI4rGMOPXZMZ2AcLk4=; b=Jc2hSMQrpVe8IC1I
 cwZjnVViMy2607Xm6DcqgbEJ75g+vzgLtFOgEOsOaYpVDjMR3Q//L9L7jtE/QpKv
 JFssJmjXFEaPvxXsq8eQr2u8XC+NZfdcTrHgcQHD34Qnz0NYN/3E4soffEld+snS
 aTGv9QtiEvnt0qAA/jt7tg+hovQzjT52GzQpZRt7jzCHCa/HHtjyL3XGBw58Q4Zy
 nzu59VghgzjGfL5CVT9ylsX714NPXmDnylApuKF50LlJmbWioly+b/M5VeexJVD9
 6h6fjSvtgZteEpdDqikf+bUKCkXyDEXNg5heVeZ+tOKpH8cWflCr6nClP+liBt4r
 7Nc3wA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wftdpp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:30:48 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id
 00721157ae682-8b4dca1ef03so130646657b3.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796059848; x=1796664648; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JA7qHPfdBLtFS2qBBQt0mfgrbzI4rGMOPXZMZ2AcLk4=;
 b=YpEyzoeHC6Xme23VfWyNTihox5xq9aVS3DOp8tsf9YfXKx2Za1LDAWBoxAwZ8bSyh+
 gEyUdVuBwIFiBIC1UJywFp+FKcsuWcvc1o2X5wORXuNaWX0LtLKaOdI7sJi1aTP0Go9P
 CyYvYpq7i5C7sapAUo86FVLcSMAJg13xpbly5M4V9Ch1bkOPz6/zsxRR92U/KjmTBH2m
 c3Nnlhseo41M0Lvb7FXoCoc0+CBtRChxTBvFFso3F4uPSJH9zynaT8SCGBDyo/GomUWg
 h+XAGMiks5X8G9o9S18vjOs8ktL7rwKKRyKPEhjmw0JwlRvFU/EV5IgKUEg8yqY8Vtdl
 JwnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796059848; x=1796664648;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JA7qHPfdBLtFS2qBBQt0mfgrbzI4rGMOPXZMZ2AcLk4=;
 b=kPdgRErc2FHOAFRIXkkMLTtaeNJ9Ay7RP9wDs+z0ssVqXfh5GQ3LWeXkEyKaSAmEi7
 RB7MmDIDO8UENM8jx9pPvpKTCsYs08ENFHPl4VJjoKBz7UEUvT9wq8k1jyMb3HvHP0ci
 l2qkZYsKuWIuPE+a//woQwMYfTAIfp12DCBgnlN4mLxc3yxau0k1AKmIi0h8vmOxyzI/
 hTv7njtETeAUwuDkFgealhwUclrDUvJRAk7++rqJRbDquywBd1C4uIWjo+/3JKtjq63+
 vu6zwhGB68K2XxAdAIoWAXC8JGTqJAG2qK5v2rCFRVlbdGSnUwbfjI3evRdtbIfqNzY5
 ZkXA==
X-Forwarded-Encrypted: i=1;
 AL+hErEsdsR61WPkNUGV8vtJFA3SWybO0shweNCH+FBuSy5SaCTXE0G4KncdJJ/+Il9ncXkTHx0KQPlQPZ2v@nongnu.org
X-Gm-Message-State: APuU4Z8HpV4p0rMiqPxeFlaNNrVpqa90esKwl9BFZnSnA3E/QBTqfygN
 +q0a35enaSFs22EHYoHVzH3ovKCezCiG7l5niGT/ZV7QALtf5mkDlQfxQvE5ZBq8MnCqrUYrHPL
 7yDxjcgGbL4Vsa4DxAtW9dHJ0JJSdDOlCi/pPh9ctngPUBr3ukAYcUnjOTA==
X-Gm-Gg: AZFdTZd0+/VBmg1Pg3L/wvnWWwkoPiiRiXON8MWVCMSJXH2R1HJEMaysR9M+XOoQ9Sy
 hNbN86CWKX+0gmiCvkDGS9+1nBz88G1hGMolucZnGRHEii5whS6E2vdDlsxAclHowBdWXaZHiry
 KFWnAdi54VVDhpATZmOYtxSMM0q8HcJJDeOeJNbbkzr3OECxujZIkZopcr685SbpHA5BM5j+6FY
 bPJHyn5QI8JgxMu//fXAMpFmL42bgDGl4SWUUwCdxJwIZWWg8iCvXJwgQVWBXa3IL5a+TQugxlM
 HP4RA1bfYXglagZM4a5s+JbTIUz5nOpxFjyJj9/aWPfXxCCKWLJ+S1IIYicHXG6U1QZKK6kuyXr
 /zEAL0ePQPWmFzdTDx6w/BnjE8dSUnjGcocsjEnr1QNDF7p5MhRS9aCnvQi4XaYUSgood/Glsfi
 dOHIuEmyNWzyZ92JaPxUga7kv+IJ7N9M0e4VSA
X-Received: by 2002:a05:690c:dc5:b0:8b2:e86a:8f0a with SMTP id
 00721157ae682-8b5205197b8mr156099937b3.59.1796059847948; 
 Mon, 30 Nov 2026 09:30:47 -0800 (PST)
X-Received: by 2002:a05:690c:dc5:b0:8b2:e86a:8f0a with SMTP id
 00721157ae682-8b5205197b8mr156099687b3.59.1796059847471; 
 Mon, 30 Nov 2026 09:30:47 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b9add26sm66352924f8f.44.2026.11.30.09.30.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 09:30:46 -0800 (PST)
Message-ID: <69b696a1-4679-4d7c-ae72-cf3ec624f48e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:30:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-11.2] tests/functional: skip tests using deleted
 Armbian package
Content-Language: en-US
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, =?UTF-8?Q?Daniel_P=2EBerrang=C3=A9?=
 <berrange@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>,
 Niek Linnenbank <nieklinnenbank@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>
References: <20261130162700.3580719-1-brian.cain@oss.qualcomm.com>
 <47c3dbf6-22d7-48c1-aace-888d58558252@oss.qualcomm.com>
 <87tsky45s4.fsf@draig.linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <87tsky45s4.fsf@draig.linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OSBTYWx0ZWRfX9ZlNVhrDXnCg
 nbcAY2xbwNwQdI4KUsI1KyV90DCZwrIwbgOHhZ0k3V7CBpEbtstYF7OxQ68QgwXVb+ZJjwvNTOr
 VQ6RoIh1VK4QxqUG0IozUR5OeHx6O6M=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0db2c9 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=ehYRL7wMAAAA:20 a=EUspDBNiAAAA:8
 a=2IIBheysc4N1s-WlEhcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: VXsqxmZHK8qC6Q97U0_s5v7wURwoxdlm
X-Proofpoint-GUID: VXsqxmZHK8qC6Q97U0_s5v7wURwoxdlm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OSBTYWx0ZWRfX1yKf9yHyg8VW
 DgeOQQ0tvbqV+ZCcNnGFZr/GvrkwLMDt0EvwlqdpA0WhA9tDDAc6lwo9T612JnvHStZDIRousyj
 hFzxhHVWpXAvuEVHrAeFoHCGj/6fRz9o7LEfv9p4LggHmeA/s3BJW+KoOQoz5Whhz3EhXRan2nI
 JTWI/hMZhucQFJ3gOGEkBaIYQTmivzUZ2mBuklxeKrEYnn27ocqDyW3oQVJ3F87tISrAINT0mCJ
 KYtZzvwoLwPsVOBDcqcdtciMWk6zBGT61b9ozUAVx5FXxP0UojNAYxUPq/P6c9elF0k2mdXE+nF
 7qHg85eCFpAUwWaW3IypZOs+OxtYnyrr0CbFA/4ol6PX4jljF1Ec5spWkrVtm3Y9nYRRZYdlNvz
 Q30kBMWgDLq+v/t5uroAFI+0amEDEIvs0sjCY6MxOHAEPhrZDuEeQNtBrCfosjDUF2CNxY3T47t
 snKQ0operzbgI7X9K9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300069
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/26 17:56, Alex BennÃ©e wrote:
> Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com> writes:
> 
>> On 11/30/2026 8:27 AM, Brian Cain wrote:
>>> Link: https://lore.kernel.org/qemu-devel/20261123170050.4166517-4-berrange@redhat.com/
>>> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
>>> ---
>>>   tests/functional/arm/test_bpim2u.py     | 22 ++++++++++++++--------
>>>   tests/functional/arm/test_cubieboard.py | 15 ++++++++++-----
>>>   tests/functional/arm/test_orangepi.py   | 19 ++++++++++++-------
>>>   tests/functional/arm/test_replay.py     | 10 +++++++---
>>>   4 files changed, 43 insertions(+), 23 deletions(-)


>> I cached the asset at:
>> https://github.com/p-b-o/qemu-tests-cache/releases/download/cache/
>> d960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78.deb
>>
>> I'll let the tests folks see if they want to use it, or update to
>> another location.
> 
> We should either update the tests to use an available package or drop
> the tests completely. It looks like Armbian is still going so it would
> at least be worth trying their trixie images.

These cases are useful for my area of maintenance please do not
drop them, it is still cached and working for maintainers and
developers to run tests since some time. OK to mark it skipped
on gitlab or if no cache available. It isn't because nobody is
willing to serve the files on public places that tests has to be
removed. This has be discussed over the last 5 years and there is
no official decision taken by the community on how to handle that.

