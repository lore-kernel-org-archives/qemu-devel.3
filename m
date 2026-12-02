Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BE6606A32F
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L2u0zirg;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QqhK4XvN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYqxN-0007Da-Io; Wed, 02 Dec 2026 15:29:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYqxM-0007Ce-Cg
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:29:36 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYqxK-0001dg-4G
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:29:36 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2ItwHU1273224
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 20:29:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 z68VSVapuDtQKK8UXreNwAUffZ+rEcPi0Ot3LXhht20=; b=L2u0zirggjCBx8oQ
 rx8VXIwW1f/rkYJWodHNcZbS+lISNZB8feE+1te7x6pDWAWR18jEIleHNlb3M96J
 PPnW7IQxLf2b6wswIZGuwBfYBQOefYe4ymS07pqxC6Ta+HWrU2TWv4du2g9645N4
 We8JTzUTP+P25A90GBj6GLs7oCRnZwe1sT52RwwghPwkOR+7C3btlLOeSTTMKbYW
 y7U8VvVmwRdw2ovKSTSJTpjKVLIZxZGCZHoy94PXSTyaYYeAbNKeN5ENaeOYRmNo
 vEj7/kPGugS3sDAiCmmWPFlzm5KdoExHXPRxSFGxHO4yZTg/ZSi2fYv67K6ZPUK/
 O8CrYw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y20g9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:29:30 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-386a65fca25so13413119eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796243370; x=1796848170; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=z68VSVapuDtQKK8UXreNwAUffZ+rEcPi0Ot3LXhht20=;
 b=QqhK4XvNmJ4BUmblvEFHDS1nwZmaAOcN4AJm+9S3tNp5e1Rjus5I7naCbFzGhteqlw
 h7kgJhJhQB+TMhdTge4SMExsEvudEdTiiNiS9Z39cgrSzMgYqmPjGcfGUVirYtHMYbCc
 3yZjsFVCSZgjBExQs8zznE8uLCtL/Svtotyc4TqWzTv1zReoa1o+ONJRxhcp9qah2gJr
 UEFCdSy7WXoSKqAHD0gFVfjED4eOmKwYieTMKh83cFmoH65Gyp7kHqJHChhLsoqSmnuK
 7/1YZOICjl4nMUnCAeD2/tXj7VptfQJIiej4BIoKCYKjzTSJjQ7krfdgzVjtyBWYDHan
 niqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243370; x=1796848170;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=z68VSVapuDtQKK8UXreNwAUffZ+rEcPi0Ot3LXhht20=;
 b=GAQHVWWkf38YSWr+B7G8uyOrS9yU9ghwriP9VK35k5OjB3WuXby2nVQcJfY+g4hUK8
 32RQmx+kbXkoFOgfpI2dee+Tn3w/cJ6wXgEyoGbGN1Ci1dasicmb8/dOXTVw0xyJyVOL
 vedxFnkXywmHtZvaO3eymq/5GeEy+YnuewTo4Gp3z40p1ihiAfvyQlWIh0OEdxKlcsaL
 Ibkl2k6/npEKJheKaGvU5ZeWdviBlsUyJ9jdP60oNwBj8iczr9ZU7LZabhcooAwpL+bq
 d3Q9cdw2Lc0P7NUq+kXW5vk7ajqYHycOoUGelJqK5f+jr04GkcaMdol0QOumIVIS3por
 1Clw==
X-Forwarded-Encrypted: i=1;
 AL+hErH53dDPDfeGT5fQsT/RVSNquXvV1jjZAtpzkXkg3KhtQJlvK6e1mwsas3/UAqGznq3G83VgyX3YXGkg@nongnu.org
X-Gm-Message-State: APuU4Z+iKEignAYoZorZ4qK+wUS/BKGWDIggeJl/yVf5f2Vh/YBi2GmI
 wGdUqHEOpu8A9Rw06n6Dnb2Dp5bN3R3aRIydniaufqq2AY5ge1non9767gRLEyE6ghiFpeZmVQe
 Hmpl5AcaYO7HOpzAi2i3dhkMXUqsYheSWWc5kFjjQ13vCEkRgGqDE/LcUZA==
X-Gm-Gg: AZFdTZfHW0oGj/XsWo8JYFrqsGXXAFD3EcVO4tNCsC/ObnLHtZTMByoGFRmwIAJ+lGP
 s0kWHI2U95yr8+HyfU8afycAH3XpKazpTmbviy0GhmEBXz6hSWcsvZ3tFaHMUpJQp9a76iN/Gaj
 0fB6cYo4YUG2lPM1I/gKz6C46U5XFWuyYkTcOcyNNm8kVIPr+NcKW2UToKqMhy7f6xSpflcqzzi
 T4Bv9eMUs8QqNverM0hWuef5O6eXHUhXt3xQjK7aDQJ4cAHDroSbLYKBeHHxjuDHyAxQzxZHko3
 t7UcD0u+bOyyaFu25Gx+h8pLAyFmm3g1BwfrKf5iJBBafs1e0KuyaHKMvkqhpjYMu10Nv4h30kz
 s0zWSsuQdSnQPLTKCSHCpIjyFGPCZmBwlARzedLmVKjqKRSJvb6gFx3zwsI6AWnqcb9BhLLPG7u
 jWDT90hlsPVpjou/QfSfbupSX/tGzX5YwzxNpMQbXl3A==
X-Received: by 2002:a05:7022:3a0b:b0:1a2:fa1d:1de5 with SMTP id
 a92af1059eb24-1b5568d861cmr39268195c88.20.1796243369840; 
 Wed, 02 Dec 2026 12:29:29 -0800 (PST)
X-Received: by 2002:a05:7022:3a0b:b0:1a2:fa1d:1de5 with SMTP id
 a92af1059eb24-1b5568d861cmr39268164c88.20.1796243369109; 
 Wed, 02 Dec 2026 12:29:29 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm150613999c88.14.2026.12.02.12.29.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 12:29:28 -0800 (PST)
Message-ID: <d0ff9726-51d2-4512-9c52-f5457fef1717@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:29:27 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 1/1] meson.build: windows-arm64 build fix, use _setjmpex
 instead of (removed) __mingw_setjmp
To: Richard Henderson <richard.henderson@linaro.org>, qemu-devel@nongnu.org,
 peter.maydell@linaro.org, pbonzini@redhat.com, stefanha@redhat.com
References: <20261202004603.2002932-1-pierrick.bouvier@oss.qualcomm.com>
 <20261202004603.2002932-2-pierrick.bouvier@oss.qualcomm.com>
 <697571d6-8dbf-4a82-aad8-c88e963ba3bb@linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <697571d6-8dbf-4a82-aad8-c88e963ba3bb@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 22C-EIsF8LoV_NEF0ja1rXBJlnb7z4tk
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b107faa cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NEAV23lmAAAA:8 a=p0WdMEafAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=ZXHScgB3AsdMTpjg7u0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4MSBTYWx0ZWRfX06KoOKSDWrLh
 3RpIAWN+Y4gaY0leNdMAA5XZSQ1V+xyOMyaP3A6112GDRjQDx0605/DYWbl6G2ZmozpRugdijEw
 UmF7y8tzLnwMQX4NxoMs3qGQvsbnUQI8lhsdjuNPg7QRYwQLmb31tvXwZspX/SXHrzLOI2siJ1U
 96F5cE5RhP5WwLeUVLUkGYZk3018VTrq1nWSUQLIEe8jmoFlNdgOqDZ8TWe7sAstyKycn7qxHUG
 PZdYYxBMAB5+HA8WWcbgZoai3EOvAq2Pu1+dgvwSEtpLIHPe0Vd99pi/FYx0XUpCjFcnpjR6hQR
 G6wZeIPeWwrKe87rBs6GRmGJygU275EAh2KhJFThp4T9X2utptWy39JmSyQpTYUETG/XyyGNdwK
 J6iWWFJwY/+W5Eh9uXF/IzjPnpvcPLEAxdhY04wqdKcAicq+rVxVUyO3G7ja9kvD6Fn3P5FbRDD
 9owFMYx+AwBqbLeCArA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4MSBTYWx0ZWRfXwmEqDLf8vDj2
 X8cl6VhNogKDC5ChBuku6TpFUzOl87jVgfh/nC4VUffc7N/SHhexyHRUmWdqLnTF2ngG4YvXGlj
 23OEKuYRIkuIoMJ9BnJTfKnts1e0BB4=
X-Proofpoint-GUID: 22C-EIsF8LoV_NEF0ja1rXBJlnb7z4tk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020081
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/2026 12:21 PM, Richard Henderson wrote:
> On 12/1/26 16:46, Pierrick Bouvier wrote:
>> mingw-w64 removed __mingw_setjmp for aarch64, as its usage was
>> replaced by _setjmpex, which has the same functionality:
>> https://github.com/mingw-w64/mingw-w64/
>> commit/326b51ef75c4dde099edb063a573b7d114a93af1
>>
>> This change reached MSYS2 with toolchain update a few days ago,
>> mingw-w64-clang-aarch64-crt14.0.0.r757.g7dceb7d77, and configure now
>> fails on windows-arm64:
>>
>>    ld.lld: error: undefined symbol: __mingw_setjmp
>>    ../meson.build:3226:4: ERROR: Problem encountered: mingw must provide
>>    setjmp/longjmp for windows-arm64
>>
>> _setjmpex is provided by the Windows CRT, so this works with
>> both older and newer mingw-w64 versions.
>>
>> Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5052
>> Link: https://lore.kernel.org/qemu-devel/20261130221153.1182504-1-
>> pierrick.bouvier@oss.qualcomm.com
>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>> ---
>>   include/system/os-win32.h | 14 ++++++++------
>>   meson.build               |  6 +++---
>>   2 files changed, 11 insertions(+), 9 deletions(-)
>>
>> diff --git a/include/system/os-win32.h b/include/system/os-win32.h
>> index 22d72babdf4..f3896763cdd 100644
>> --- a/include/system/os-win32.h
>> +++ b/include/system/os-win32.h
>> @@ -56,19 +56,21 @@ extern "C" {
>>   /*
>>    * On windows-arm64, setjmp is available in only one variant, and
>> longjmp always
>>    * does stack unwinding. This crash with generated code.
>> - * Thus, we use another implementation of setjmp (not windows one),
>> coming from
>> + * Thus, we use another implementation of longjmp (not windows one),
>> coming from
>>    * mingw, which never performs stack unwinding.
>> + *
>> + * mingw used to provide __mingw_setjmp, but it was removed in favor of
>> + * _setjmpex(env, NULL):
>> + * https://github.com/mingw-w64/mingw-w64/
>> commit/326b51ef75c4dde099edb063a573b7d114a93af1
>>    */
>>   #undef setjmp
>>   #undef longjmp
>>   /*
>> - * These functions are not declared in setjmp.h because __aarch64__
>> defines
>> - * setjmp to _setjmpex instead. However, they are still defined in
>> libmingwex.a,
>> - * which gets linked automatically.
>> + * __mingw_longjmp is not always declared in setjmp.h, but it is
>> defined in
>> + * libmingwex.a, which gets linked automatically.
>>    */
>> -int __mingw_setjmp(jmp_buf);
>>   void __attribute__((noreturn)) __mingw_longjmp(jmp_buf, int);
>> -#define setjmp(env) __mingw_setjmp(env)
>> +#define setjmp(env) _setjmpex(env, NULL)
>>   #define longjmp(env, val) __mingw_longjmp(env, val)
>>   #elif defined(_WIN64)
>>   /*
>> diff --git a/meson.build b/meson.build
>> index f8dd3926dd8..35e10d8cf10 100644
>> --- a/meson.build
>> +++ b/meson.build
>> @@ -3209,15 +3209,15 @@ endif
>>   if host_os == 'windows'
>>     mingw_has_setjmp_longjmp = cc.links('''
>>       #include <setjmp.h>
>> +    #include <stddef.h>
>>       int main(void) {
>>         /*
>> -       * These functions are not available in setjmp header, but may be
>> +       * __mingw_longjmp is not always declared in setjmp header, but
>> may be
>>          * available at link time, from libmingwex.a.
>>          */
>> -      extern int __mingw_setjmp(jmp_buf);
>>         extern void __attribute__((noreturn)) __mingw_longjmp(jmp_buf,
>> int);
>>         jmp_buf env;
>> -      __mingw_setjmp(env);
>> +      _setjmpex(env, NULL);
>>         __mingw_longjmp(env, 0);
> 
> 
> Is it really a good idea to mix interfaces like this?
> Surely _setjmpex should be paired with _longjmpex.
>

_longjmpex triggers a stack unwinding (with SEH), which crashes with our
generated code. That was the original reason to use mingw variants.
the setjmpex does not have any side effect like this, which is why mingw
commit says it can replace __mingw_setjmp, and why they left
__mingw_longjmp.

IMHO, the right way in MinGW should have been to leave __mingw_setjmp
defined (and defined as _setjmpex) instead of just removing it.

I tested this patch on windows-arm64 by the way.

Regards,
Pierrick

