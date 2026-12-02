Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50571606A32E
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tjv9Vulx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HbNkdO/m
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYhK2-0005Kq-J3; Wed, 02 Dec 2026 05:12:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYhJz-0005KM-Sj
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:12:19 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYhJy-0000I7-3e
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:12:19 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B26pRXa4111179
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 10:12:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0fG83SlnzKvpIaStsxo4s8b1RiIWI5ZehrpQbbo44ks=; b=Tjv9VulxaU0tPs3M
 duV+sP0A6XuoJyKHmOIJo9COj85wSWKoiMPKX+5x+Up80AYPpljEL9zqKD3WRC3x
 Vz6T87p5ossOPdj3EFssbbiJHb05YiBIw8tqlGvEUY2/WM+Y4VEINIXoSXCczB3g
 s0ZCU1S8617m0yQ6LCUBvxlamV+DVhO4c3uZ2De/TJLRxFyg9vmqBLXclqFd5ZyC
 n1a0w9DMO2Kqxe5+GC/X+dl96UEPt9B8iVrfOvHrk4fsCy8gda9lm3OQx3yRoNB6
 cdeB2EB0fkYdL/+R7U+Vle5ZkHlx9VPtgbjgOyoROTShzmdeQbSaxRWyoDxxSAfK
 LySpfQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vks4s-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 10:12:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9495c71055bso1431530685a.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 02:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796206334; x=1796811134; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0fG83SlnzKvpIaStsxo4s8b1RiIWI5ZehrpQbbo44ks=;
 b=HbNkdO/mnAdxg0Yc7O7VixKs6jH3f1W12D/mSpGL+NX8XdFsokrSEH3g1ZiOfgdXaf
 TtJuDL90x5f6xM7pyk1iJ95qebiiY60kP0oUO+WsaN0AltQgamsvqx6CDP+IIKLprxfM
 pVzTaWWT8nuHDCKVi+XQoafImUtz5k/3oAj2yivNTA3OcismYDg9yTfJ1Oiol9+U6hiR
 tbQmFbqTUc8g2s0sBe363ndFkhuKFXPXRmO9Xjlm/jS5grqwH6L+8TWGenbt3u4SrLI2
 nS/tmU7CuJLIbBTyboWhiJqiyVCqr8IC0wG3xSxlNcMgz4JOJZJrkAVtSAAbpWbtXeBK
 WqYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796206334; x=1796811134;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0fG83SlnzKvpIaStsxo4s8b1RiIWI5ZehrpQbbo44ks=;
 b=UWPs78RouhuibQU02VGeUn27YXYvUDwSJybCcUNUCfwhEBM5HgCn5bSfNaeNSjDCui
 nrvEKjA4MV9ug5O54F7b8Q6AJ2ZA8WIR1KiQ+UT89PyWwwTJwNar90tqWmRQNDyV8G/N
 LFibqH5MIOy2xQXnvsDfhs2KiUa+B/r15fbbkTpcgHB4ATnfJtyim/nJq3hpeWzFa4pj
 wtm+rVe6uyEEcH3txzFNKjjTP+r7oZzgY2BvXS0WwPg02OI4NvjV5FCHGTUK4x6bSWgk
 DAg4caHUyUgx4qf5XNm6It249H8CV0dhR7ahx6gTT4SQbTt6Kg5vVU7nvOGzUWYFudhk
 pHpg==
X-Forwarded-Encrypted: i=1;
 AL+hErETGGOvbUKg/11KAABdQzwcYbyyaW1cNq+t16FUTeb483FCvQnNl0lEarpbC/2cbg+70+g7v3qXcsLW@nongnu.org
X-Gm-Message-State: APuU4Z+VRcgywRdHCrTTralk01gwQRnNhaFv/V/AcdrZ4PoMR0l+MYhy
 gOfpHNMl7lqMxkTosk9U9Tl3F6GzCxZOJfBRohsq+GBxscPqN7njUECZaz+ZvyKVrxahkzqiAxi
 tFKJvFEZswcbEBbKCedmMmv5hBhDPgw3BYAG4pNgmhQRqKisbGmwUQYrpNg==
X-Gm-Gg: AZFdTZd7X7mucLEdJKvXh4sREV522pLNlangNSqxFN0rdV6BST3CiaNSzArpaOIA+ro
 PR7LzQp2oioaj7rVuRDsIQNMvS867o58rAGNoL0cl85wB5nN9dcymnubrBJbIvaVtRNrSyQ/C26
 Ji4uCQsldIbkGqCDRviJe43Yw6LW8FCiep34HDTxPL/tzQoVn+YxIEIjB9wXZ38InUDDsY69UAs
 4TYew28ZV4USuNGZB2rJ7M1rY1EHK80zn4fCr6ceNYRqigNFu8wu0+WnYr2BL/HsgMpLlADTPDQ
 CSbMKFeMOG12lPtHJC74TuFC2U7EiYkY68jEXPSF7Bh8COuw68JLsHN+uNpsaTadAKEaYBfYoKw
 Qkfky7gW5XkKDeF2wtGKyHVIVQA2cDQlExtW/1blQ8b/iuZVGs3TlQ/Ii/cS+uJaeIxhfXV6k03
 SrGZ96hOg3c1lrcA1908HDX4mR9uBmLQ==
X-Received: by 2002:a05:620a:19a2:b0:93f:5f83:2ca3 with SMTP id
 af79cd13be357-949bab4704emr6828730085a.54.1796206333902; 
 Wed, 02 Dec 2026 02:12:13 -0800 (PST)
X-Received: by 2002:a05:620a:19a2:b0:93f:5f83:2ca3 with SMTP id
 af79cd13be357-949bab4704emr6828727185a.54.1796206333460; 
 Wed, 02 Dec 2026 02:12:13 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf62f7sm75757924f8f.13.2026.12.02.02.12.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 02:12:12 -0800 (PST)
Message-ID: <bc266979-9635-41ff-95bb-73fcaccb3480@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:12:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] meson.build: windows-arm64 build fix, use _setjmpex
 instead of (removed) __mingw_setjmp
Content-Language: en-US
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Stefan Weil <sw@weilnetz.de>, =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?=
 <marcandre.lureau@redhat.com>
References: <20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com>
 <48bf78bc-173c-4bb1-8230-50e465a0a95a@oss.qualcomm.com>
 <4059cce1-9bf6-4849-8327-6d4a8f3c2e11@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <4059cce1-9bf6-4849-8327-6d4a8f3c2e11@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX9pat4dV8XPCK
 h8rrcY5DvpkU2pBThLiHMpj4Gix7qa2j8WEx0UbPFL7FGsGWSSF1JZUMvMIEpKx2IaywjCqjBiG
 aNC8p/AurL/xwdMYjQ1WxjjW7FX4B75PJAG5XRf20xBuBBFXZ6K2JBVpfz5tTviewsioAbeJXLH
 GE4feoS+s1nQTKCZY3ke2409Ix65HULvAMWXhXt2UrrscRDei0MLWvEGfna3c/TZXKe+SH6NS0n
 ItOmPitgOYAbI1Y8RZ6KhS8y35rj4mX5s2LOOm1Rj1DNhx6sXgmEP3vAUSM3bc9PTxj0z3wFuPp
 3C8XNLZyGSoKMhWAMEBntNHMgQtmODtFWwK9bPxZi8T8Elz6lAp1CBajLWmu/rGXbz2bEQdKtdT
 qr3TlNVqwTxqhaHQUoD3Uidzkosd8m0U+zFRal1/PQm6zWwfLmhbxX6jBhuz2P4DzJNbcn+aFt9
 zCGbl42EL7xwqIHzxvA==
X-Proofpoint-ORIG-GUID: a9gtm4z2AoiSoIMMDDdZhrS_EgxxG_LW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX5kQk3giuF/hz
 Wupebnf6z7STjTtib9XWuGEpqMdxpSqzWAxAhvT/waEu3LuCZcVQf91yfs41BrBwFwu3zy02LCe
 Y1VCsi0GUhvPbsGa+vz6mX83x06H8y8=
X-Proofpoint-GUID: a9gtm4z2AoiSoIMMDDdZhrS_EgxxG_LW
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0feefe cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=gVAVW0g_zrPHE-7I_XcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 1/12/26 22:46, Pierrick Bouvier wrote:
> On 12/1/2026 10:56 AM, Philippe Mathieu-Daudé wrote:
>> On 30/11/26 23:11, Pierrick Bouvier wrote:
>>> mingw-w64 removed __mingw_setjmp for aarch64, as its usage was
>>> replaced by _setjmpex, which has the same functionality:
>>> https://github.com/mingw-w64/mingw-w64/
>>> commit/326b51ef75c4dde099edb063a573b7d114a93af1
>>>
>>> This change reached MSYS2 with toolchain update a few days ago,
>>> mingw-w64-clang-aarch64-crt14.0.0.r757.g7dceb7d77, and configure now
>>> fails on windows-arm64:
>>>
>>>     ld.lld: error: undefined symbol: __mingw_setjmp
>>>     ../meson.build:3226:4: ERROR: Problem encountered: mingw must provide
>>>     setjmp/longjmp for windows-arm64
>>>
>>> _setjmpex is provided by the Windows CRT, so this works with
>>> both older and newer mingw-w64 versions.
>>>
>>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>>> ---
>>>    include/system/os-win32.h | 14 ++++++++------
>>>    meson.build               |  6 +++---
>>>    2 files changed, 11 insertions(+), 9 deletions(-)
>>>
>>> diff --git a/include/system/os-win32.h b/include/system/os-win32.h
>>> index 22d72babdf4..f3896763cdd 100644
>>> --- a/include/system/os-win32.h
>>> +++ b/include/system/os-win32.h
>>> @@ -56,19 +56,21 @@ extern "C" {
>>>    /*
>>>     * On windows-arm64, setjmp is available in only one variant, and
>>> longjmp always
>>>     * does stack unwinding. This crash with generated code.
>>> - * Thus, we use another implementation of setjmp (not windows one),
>>> coming from
>>> + * Thus, we use another implementation of longjmp (not windows one),
>>> coming from
>>>     * mingw, which never performs stack unwinding.
>>> + *
>>> + * mingw used to provide __mingw_setjmp, but it was removed in favor of
>>> + * _setjmpex(env, NULL):
>>> + * https://github.com/mingw-w64/mingw-w64/
>>> commit/326b51ef75c4dde099edb063a573b7d114a93af1
>>>     */
>>>    #undef setjmp
>>>    #undef longjmp
>>>    /*
>>> - * These functions are not declared in setjmp.h because __aarch64__
>>> defines
>>> - * setjmp to _setjmpex instead. However, they are still defined in
>>> libmingwex.a,
>>> - * which gets linked automatically.
>>> + * __mingw_longjmp is not always declared in setjmp.h, but it is
>>> defined in
>>> + * libmingwex.a, which gets linked automatically.
>>>     */
>>
>> Do we need to add libmingwex.a to LDFLAGS?
> 
> No, it's included by default.

I supposed so, but better to check ;)

LGTM then!

