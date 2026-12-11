Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED766606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OTZFN4HM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JQfrl9PC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4iL-00081A-Ly; Fri, 11 Dec 2026 12:47:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc4hy-0007pY-G2
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:47:02 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc4hw-0006tC-FF
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:47:02 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuUCp787738
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:46:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0hkRwLiMM8XSMKOYdS21Eh6rEPV1nPTauwgJjdiBio8=; b=OTZFN4HMOR9SxBrE
 Lnrifzm37rPq2yD00rP5FPeznLT9KGHwrXmT0vX4iblZk7lb4vUQDbruOWvIO/Gf
 fm/nCJ4lsxouTb4mSl8emeNP+mb3OEBMzIwsASKCQvqVa2aVnfNo/yule23DloDe
 n/7YTKcyBajt2ZUFBiD7Jvn/OnuPGPZHnqcW3WppoHPw5o95n8AAEe4XIckNKL2e
 UMlMHvZYGke6kROJbEOc8xBQF7dhF6N3s7RZJfxETgSp8LA2CdZgGjqjLua9Jkwt
 G9Ss+OcpCVFOFRhibBVlYpBfXpzBhx+sik0bdZqNxJiIRKmZDcRyJ4AKu5Oz5rgE
 pwvXWg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv2n6c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:46:57 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-341eff9e381so2212214eec.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 09:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797011217; x=1797616017; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0hkRwLiMM8XSMKOYdS21Eh6rEPV1nPTauwgJjdiBio8=;
 b=JQfrl9PCwDqQDnI+vfBOl2GTPTPx52qy5UptfAndYeIVaYTM/cqWfUs+3oqG5qFFNw
 ZFunOmIzV2bhS9mc0kyo/5y9YiDSOYErTVdiSxGpipuqK/n1qVXMuzFlAgD83YvosfVD
 FZYu2WD6aJ7mpOzaWyScwx4bGP+wc5Sd5ldtkV7rFs6BJ61kQpxp5z22qsTJ3Md9Ij2K
 n/puZJRGyy0MrEiHIaEJUsFCFTDOK62WmbS3lbtTdKfz7sN57eE7xhZDW/QyW+zjUhiT
 743RHz4f/4PNO9NNhRX9gJhfBZZx1+TRpUUVV/2v8kuCV4LtY0dgbJ4l1Rx2bLrM0Hj2
 WN0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797011217; x=1797616017;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0hkRwLiMM8XSMKOYdS21Eh6rEPV1nPTauwgJjdiBio8=;
 b=vNO6uKFMaxiuvLgCseaA5WO3EKXzSiJ4bNo1qMWJK0V3i/2+lFZns62/Z9qblt7TnE
 TUVqvy9y8BO932v0Gc6QMnpJUGeBU8TYv1crBzw+4Od3lzJ7/FChW4VfaPCk5kehMEk5
 mZOBZ8j1B3X/a00a7jn6CC3FXoragLCGYiQ4Nc+tHo5UtEaZZ2pqK/ifGy3tj6vxmnHv
 ikBmhegWQOVsIdMOZaAYcrC0orABinQn+ZSJknjOkHTYEeJqK296BMnN3t3v2G64ddb9
 5gteY42V1mOHm1uS07APsepx15/zZa4KBs1pm6Od8oy5Ob+WThwycVk2nBXI/zo7DOfW
 5SbA==
X-Gm-Message-State: AB4q+uGc7Bs9RZWQVTDag7dNdyPY0I+WROrz5s3zgaLfxIBgK+yoSLUe
 w488q3NkKmqeWWiCusfe5l2FClo8xEK/N/oaYdLEcDwHTn4c3NKuu3Md+agdbfgbtf4xwxTuBjK
 6+gHal1n3DDskmuYrvFcYq3iDqtmGhDZKHlX/9Mqr+nZzMjDUgFy4LKHx6Q==
X-Gm-Gg: AZFdTZcznxRH0gVrwz28LGZF5Pmh+FKdH38ARZgdN97lB9MLsUuFJ/nBFB3Zsr7FhnO
 lHybjFOZrt2g03o2S7iUl7Pm4ElPLkPLqkXdmnDOC8BBLrYtySryM2pX86IJ74l53dK+n02fVtt
 OvhjlVYZINJO0kMonT3Bjfji+6ZBHy3HW+tDcdbiunGnWK0rFBmheYVYxnHNfjAyqU37NBGSEdW
 h/KXi5XhVJNy4qPDBc20v6DGLeQbe7C+6ADrE6elfO+H5OFAzMSy5BWumMP2vGXQqEZ4eoY3PBm
 fBSn804/ITUj0Cb35VjkIoxEbEdT8TvKO1N1kAHC2m1n01U+Yae2p6WlMVfddJE6DxHqiVtiNVN
 ++gYa4N5eEIhDhIntUNWzDXW7RHz6xSKQoUvYkaqKIWGBgWMGPicGhrPBANffKay6Jq2y9CI1hV
 xG/y6qlvl914sdcAZgb+Pkql38niQSAB2a9AXfHDs6zzY=
X-Received: by 2002:a05:7300:e613:b0:386:b0ea:327d with SMTP id
 5a478bee46e88-389e3458099mr3219468eec.5.1797011217174; 
 Fri, 11 Dec 2026 09:46:57 -0800 (PST)
X-Received: by 2002:a05:7300:e613:b0:386:b0ea:327d with SMTP id
 5a478bee46e88-389e3458099mr3219446eec.5.1797011216631; 
 Fri, 11 Dec 2026 09:46:56 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e77f1be4sm7398810eec.27.2026.12.11.09.46.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:46:56 -0800 (PST)
Message-ID: <c1c59b25-25a9-4272-b243-2f474f03a975@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:46:55 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 35/48] include/qemu: add QEMU_ARCH(...) macro
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, Yonggang Luo <luoyonggang@gmail.com>,
 Markus Armbruster <armbru@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261211124026.1712681-1-berrange@redhat.com>
 <20261211124026.1712681-36-berrange@redhat.com>
 <76fb0d05-60e9-4f84-b42e-b7e8ad2f211c@oss.qualcomm.com>
 <axw2RSGcdU1tJPrt@redhat.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <axw2RSGcdU1tJPrt@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: TZPnWlGLo4b675kJbHjT4sUeWstpE9Ej
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c3712 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=20KFwNOVAAAA:8 a=hcvP-CpP12KeY2M1jl8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX85z2O9DzzNFm
 dvsDGYCvEO9qaB+kTQh1cNYjnNjUuEAC1Hdu3U3qPWGnLHaEMt8VHKqBVfj9jPG0MO0DoeTzKc9
 ISqtKw4sVfHQBemtwK+mDUBNOA65BGa9JlQhBdeQKUiiif06Te5A1Y9QOp+T9SEuYTQG/v3nYE0
 cmApHV7Wrd8eC0PJ02Z5tQL1y3tJCqrKVLXRIvFnOnoZhQxudfwR7Hl7v+J/TQHrINruTzO3zGE
 K3kmq6iMiX1U10vO89c1Sji6QZy/F37nJSi6cxqDFtSfOCm1YIRvh/CUeDETRqfA3tzPeH/eT/O
 A+ENPO5uT3O9YsXRdaGVGBj6NP17yaLPA/Ey+lQxH4R2Mvsry8m4ppEB/KOAJ5qN9d3HRkvKqRr
 54arAVXm6yMYcizsiaWeXK92SCLkdMCTWQFcr8ce4Aw3h+uLsY9A34wI8/0c9xLv9lf7Qi2yCga
 0swVwyNVKa3HkUE6saw==
X-Proofpoint-ORIG-GUID: TZPnWlGLo4b675kJbHjT4sUeWstpE9Ej
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX71KSEcXUaklC
 pyzP62ay/kfR/kk93KLXznZmXSxLbIUkDQ+1YScVQ6LJhFtQkxptI8pNQT5FqpzHUgAG63Wy4fF
 DAxdXWChXWM6cV57cdMefjXbn4xiT+k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110070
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

On 12/11/2026 9:43 AM, Daniel P. Berrangé wrote:
> On Fri, Dec 11, 2026 at 09:40:24AM -0800, Pierrick Bouvier wrote:
>> On 12/11/2026 4:40 AM, Daniel P. Berrangé wrote:
>>> Add a QEMU_ARCH(...) macro that takes a list of arch names and turns
>>> them into a QEMU arch bit mask. The arch names correspond to the
>>> suffixes of the SYS_EMU_TARGET_xxx constants.
>>>
>>> IOW,
>>>
>>>     QEMU_ARCH(ARM, AARCH64)
>>>
>>> is equivalent to
>>>
>>>     QEMU_ARCH_BIT(SYS_EMU_TARGET_ARM) |
>>>     QEMU_ARCH_BIT(SYS_EMU_TARGET_AARCH64)
>>>
>>> The macro supports selecting upto 8 arches, on the basis that
>>> the common usage will be either to create a bitmask of a small
>>> number of arches, or to use QEMU_ARCH_ALL for everything.
>>>
>>> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
>>> ---
>>>  include/qemu/base-arch-defs.h | 20 ++++++++++++++++++++
>>>  1 file changed, 20 insertions(+)
>>>
>>> diff --git a/include/qemu/base-arch-defs.h b/include/qemu/base-arch-defs.h
>>> index f2e3bc54203..0756230ba66 100644
>>> --- a/include/qemu/base-arch-defs.h
>>> +++ b/include/qemu/base-arch-defs.h
>>> @@ -9,8 +9,28 @@
>>>  
>>>  #include "qapi/qapi-types-machine.h"
>>>  
>>> +/* Takes an integer value for SYS_EMU_TARGET_xxx constant */
>>>  #define QEMU_ARCH_BIT(target) (1ULL << (target))
>>>  
>>> +#define _QEMU_ARCH_1(a) QEMU_ARCH_BIT(SYS_EMU_TARGET_##a)
>>> +#define _QEMU_ARCH_2(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_1(__VA_ARGS__))
>>> +#define _QEMU_ARCH_3(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_2(__VA_ARGS__))
>>> +#define _QEMU_ARCH_4(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_3(__VA_ARGS__))
>>> +#define _QEMU_ARCH_5(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_4(__VA_ARGS__))
>>> +#define _QEMU_ARCH_6(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_5(__VA_ARGS__))
>>> +#define _QEMU_ARCH_7(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_6(__VA_ARGS__))
>>> +#define _QEMU_ARCH_8(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_7(__VA_ARGS__))
>>> +
>>> +#define _QEMU_ARCH_SELECT(_1, _2, _3, _4, _5, _6, _7, _8, NAME, ...) NAME
>>> +
>>> +/* Takes a list of SYS_EMU_TARGET_ suffixes */
>>> +#define QEMU_ARCH(...) \
>>> +    (_QEMU_ARCH_SELECT(__VA_ARGS__, \
>>> +                       _QEMU_ARCH_8, _QEMU_ARCH_7, \
>>> +                       _QEMU_ARCH_6, _QEMU_ARCH_5, \
>>> +                       _QEMU_ARCH_4, _QEMU_ARCH_3, \
>>> +                       _QEMU_ARCH_2, _QEMU_ARCH_1)(__VA_ARGS__))
>>> +
>>>  enum {
>>>      QEMU_ARCH_ALPHA =       QEMU_ARCH_BIT(SYS_EMU_TARGET_ALPHA),
>>>      QEMU_ARCH_ARM =         QEMU_ARCH_BIT(SYS_EMU_TARGET_ARM) |
>>
>> The name QEMU_ARCH for the macro is confusing, as QEMU_ARCH(ARM)
>> represents only arm, while QEMU_ARCH_ARM represents arm+aarch64.
>>
>> How about we solve two problems at once?
>>
>> Let's change semantic of existing QEMU_ARCH_* in base-arch-defs.h to
>> cover only exact target, and not base architecture. There are not so
>> many places where this enum is used so the fix is pretty easy:
>> - hmp-commands*
>> - qemu-options.hx
>> - system/qdev-monitor.c
>>
>> Then, we can drop the macro here, and simply can use:
>> .targets = QEMU_ARCH_ARM | QEMU_ARCH_AARCH64.
>>
>> This way, we avoid one more complicated macro and make things clearer.
>> What do you think?
> 
> Yes, having QEMU_ARCH be a 1:1 match of SYS_EMU_TARGET would
> be less surprising for everyone.
>

After that, the latest confusing piece left will be #ifdef TARGET_X,
which are gradually eliminated (at least for system code) through this
unification effort.

> With regards,
> Daniel

Regards,
Pierrick

