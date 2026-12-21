Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EC1606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jCoMAqc/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cCH2Yi50
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfaUr-0001dW-Kl; Mon, 21 Dec 2026 05:20:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xfaUp-0001d6-LK
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 05:19:59 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xfaUn-0006KL-CN
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 05:19:59 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL9niRZ2695877
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 10:19:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 3F4BlFeAIgjSUPNL7ge9+D1r12nRHUwBwASFl1ZKXhY=; b=jCoMAqc/Gj0jHE1S
 uEUnLR+BvI2dAPAl+Xs/8o8z1/x6CAgFtQ9autvYciyGWTCze/rHuRMMoAxq8lQR
 X79+iOhVh2au2ftBS8zisOt4krOX/BmDTDXdV299QygHka1Wso2KbTyhHx58ER01
 Je8E1rDOggUhrckSoMzH7LC8HFMq8UAYwu34eAtFw7zqnCP8EBn5sy5B+AuWEZWv
 C1d+NvHYy+Gkdr7CFxpvUy8w63U8EWecifsFFgzFu27coZQceVQOIakKla5pRfYU
 5hzh/UVPVBkOfZrmAcexAUOLs9cIu6HbcG1UcM/3UUZfYeslo/UjViZsXszjbKLK
 nd8Tzw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrs7a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 10:19:55 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-95306fbeb58so320334285a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 02:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797848394; x=1798453194; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3F4BlFeAIgjSUPNL7ge9+D1r12nRHUwBwASFl1ZKXhY=;
 b=cCH2Yi50mcR+Ey5Rzd7DaaBuktZvDCUC00udvKLavTU7dnWRuUY5WB2ddTpAKnrilx
 ZApBxZkQGeLE2IA6XjXtLZ1mmIklf5xJ9P2VxjhiYnBBhuK1VsXAo+7VfvsUM0Jw302n
 bbaokMdy5sbIp5jcwCV9hLhZSijGaacZdphltG+pCvnXdYB8/dfTQJ97ZuZOLlkMQZgP
 bVOjvRHwzOyIeezuKd327LveZ+HZkuSDZz5b6pVCJ6m07rWyyP/F04SshRKKZJ6A5LIl
 Yd18PEqCiAj6M1ZNXNr9G9VTYXyXiIlRTXgiENyWKUi9G0T4Cf6832KVDHU0pMbWBwuX
 cN5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797848394; x=1798453194;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=3F4BlFeAIgjSUPNL7ge9+D1r12nRHUwBwASFl1ZKXhY=;
 b=RmV3DC8ARkZKOqWhlm8zUlU9vb7HpcQ+JO6PPG9/tO7Aya5lwVUdfaAjF8lAnKS0DC
 RB9HWj6HAQxJ2Jo1b2g6rorvDvCPGgkd/7yu4zkrtUBrKbKfrvRWbgOmX6g9EDUBtTrF
 qxgX6q7JtRaAtXKAJxCT3SWCuBI8prZus7ezcYRza3tsILCfX4yP0SVvAKyQfhL5G3Fc
 v2ef9hwLfs242Wd6IQ1TOpEb23ttanhz50WVf2ZORUPinHJpcZ1LmT+6Ve9Y91LnzfSR
 Vl9skKcH6VNWvguaYWX6xreFOPswa2dK67aXH9+rpxjYr4mAbLkRzsjt9VI0Ucut5kqQ
 PfMA==
X-Forwarded-Encrypted: i=1;
 AL+hErGqZrwRqnG3o/SCl6btvlNYGEE92kiTTiR2ALRLplVz8PsnR/o/JsK6r9OeB1P44xQDdoAhPpUOD++j@nongnu.org
X-Gm-Message-State: AB4q+uGtdSfKXZmLVvG1fcwKJVXELEzrmaVtWElvOV2Z/IvgGMVu6nAb
 aQZRG4e4UubKSVPZNzS6xeqSFgLj6LF27RDgQDCh90sQ1bZbgOqivA8PbFEbNbSmmZtCsWsda9K
 AlxmzrJsS+EIsKYctIVMgM4KMp8eTXTx8KlCuhwVl1YVJlqXOMCzPUmTwpA==
X-Gm-Gg: AZFdTZc0SaetJAGEqIBQZ34q47cqVxDBYFzvPUmTHwFkQmp7LFfomJauQa1SE21Mlsv
 AG0n4cbF6pqtE0czIoJU7hxI9fIt+bjmZUfXTjuZttSMDhX2EnRJk0O38+KKPxzhUDQOKgvrz8B
 Ng08qpbM/tcLufjYoVABTxptfMrniO/mXwnF90kb6XNhuf89FqdKhmxMyXCtd3qvpaYUwOGOGSZ
 a3DWJfmwhNATbecYTmcFeAt20i2+iQwR+uEKpGS6YqBx5mxX7vFo0Qa/eCW3dpyg2d3UlIlbSf7
 T9tX8rTVFark63qvqMxyZoMezPbLDEsBoi0xmr0rf2MtcGSHxDXlolRFKs+3T0bk9uW/+PjtgCd
 HI9wVJlBaBxZZtPewd15oB1rChBOy43CHe2retG25VlQHmuWK3jPlW1JszQovS/3hrb9W16m2QI
 fMCOsXdAi4MmrOhIXekA==
X-Received: by 2002:a05:620a:7008:b0:953:e4a9:e36f with SMTP id
 af79cd13be357-953e4a9f698mr550023085a.22.1797848394113; 
 Mon, 21 Dec 2026 02:19:54 -0800 (PST)
X-Received: by 2002:a05:620a:7008:b0:953:e4a9:e36f with SMTP id
 af79cd13be357-953e4a9f698mr550018285a.22.1797848393508; 
 Mon, 21 Dec 2026 02:19:53 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101cc59sm175643835e9.4.2026.12.21.02.19.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 02:19:52 -0800 (PST)
Message-ID: <eb700db9-1c77-4e0a-b477-78e55321243d@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:19:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] Harmony fix
Content-Language: en-US
To: Helge Deller <deller@gmx.de>,
 Richard Henderson <richard.henderson@linaro.org>,
 qemu-devel@nongnu.org, Keith Monahan <keith@techtravels.org>
References: <20261220042304.5127-1-deller@kernel.org>
 <74cadb91-1e1c-4ecb-b9e7-aa9a6daf392c@linaro.org>
 <216e7d68-70ea-4dce-ad4c-a10825793c23@oss.qualcomm.com>
 <f5fbc3a2-7f5b-4710-98fc-10a820042bc7@gmx.de>
 <04985c29-2bd8-4cbe-a873-e580f042f26f@oss.qualcomm.com>
 <c781660d-470e-457e-8e7a-2ab7e9f868f7@gmx.de>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <c781660d-470e-457e-8e7a-2ab7e9f868f7@gmx.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: YkdasD-Qn3QIZd9fxhKd3FIYAb2D7Lpi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX/OnRQ+gNK53c
 Kw7h9oHOHLl3G22kcjYTH/jHmySqN9PTSjSbrZ2kYAhMOs8Tt6Wh1Kvj8VqtvTJIyYp+u81mQXm
 tu8U7ZgPt3yh4tqPH58F//M/uby0MUc=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28fd4b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=NEAV23lmAAAA:8 a=ID6ng7r3AAAA:8 a=VnNF1IyMAAAA:8 a=asgiWMc-4BOXMerHRkkA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=AkheI1RvQwOzcTXhi5f4:22
X-Proofpoint-ORIG-GUID: YkdasD-Qn3QIZd9fxhKd3FIYAb2D7Lpi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX3YFtGXKLJW25
 lnmb9I3nySUSRTZhTCNfxbym8f1w+yoKq5T0Dery6p9mZnSmO01UnfuqDYC8HyrC44QG8KYTLRX
 bKjikcR5U4+5T93XXk7Mvld5Lvm+scJuLZ+R0iz64yZiWI98CZ1/V0oENRJY7qKxlENMi1gpO0W
 Ht1oHWWjExIuiNotJfrk05n72CUrc32EX+SPiOYfjcYhcEMXQEn8AySrURcul0Wn3IV7134aH+l
 +XINFIroK0H8YssXu7f00S1HAdYapg8+RN1PLL2QSPqeLHDvfdi7N/ZXFHYVl3KKYF0eusiAImH
 UJ2u2xDIZTmdOPY/H6TvYETA6wKs2Q2zB3f1nCcrVrNYVMgSHlyILlmoqkW0EGESLNwWRs8DA+r
 trR/lGfqoh6FRkq4qIRS56O09uH0FuENwa6r5kDFBDxb63QTjB6WjsoZJn3w4tS1bQO7o9WtZ8E
 zx/ZTtso67sI3FILt/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21/12/26 11:13, Helge Deller wrote:
> On 12/21/26 11:01, Philippe Mathieu-Daudé wrote:
>> On 21/12/26 10:37, Helge Deller wrote:
>>> On 12/21/26 10:12, Philippe Mathieu-Daudé wrote:
>>>> On 21/12/26 09:52, Richard Henderson wrote:
>>>>> On 12/20/26 15:23, Helge Deller wrote:
>>>>>> From: Helge Deller<deller@gmx.de>
>>>>>>
>>>>>> The following changes since commit 
>>>>>> e3245deb0de0f44ac2b779cda2ff21fb0f1b0e49:
>>>>>>
>>>>>>    Merge tag 'mkulke-pull-20261218' ofhttps://github.com/mkulke/ 
>>>>>> qemu into staging (2026-12-20 13:22:04 +1100)
>>>>>>
>>>>>> are available in the Git repository at:
>>>>>>
>>>>>>    https://github.com/hdeller/qemu-hppa.git tags/harmony-fix-pull- 
>>>>>> request
>>>>>>
>>>>>> for you to fetch changes up to 
>>>>>> af5b7419dc4dddfa826159edc3b50a6ffe48709b:
>>>>>>
>>>>>>    hw/audio/harmony: don't fail without a sound card (2026-12-20 
>>>>>> 05:12:14 +0100)
>>>>>>
>>>>>> ----------------------------------------------------------------
>>>>>> harmony regression fix
>>>>>>
>>>>>> The new harmony driver introduced a regression in the CI for s390x.
>>>>>> Warn if the voice can not be connected instead of erroring out.
>>>>
>>>> Maybe use review process before pull request?
>>> Yes, that would be beneficial.
>>> Can you describe, how I can do that?
>>
>> This is described in our developper documentation:
>> https://www.qemu.org/docs/master/devel/submitting-a-patch.html#id21
>>
>> You are aware of it, contributing since at least 10 years ;)
> Heck, yeah :-) It's that long already? :-)
> 
> No, sorry, I mixed it up...
> I meant the possibility for me to manually run the CI testsuite.
> Is there some documentation?

https://www.qemu.org/docs/master/devel/testing/ci.html

For s390x you can get free access here:
https://developer.ibm.com/articles/get-started-with-ibm-linuxone/
(personally I do not have this one integrated with CI and run my
pre-pullreq testing manually there).
See also https://github.com/p-b-o/qemu-ci#qemu-ci

> 
> Regarding the review process:
> It's a good idea, but somewhat frustrating if there is no review, even
> on generic patches.
> As example, the "lsi53c895 driver fixes" patches I sent, which is still
> waiting for review (I will fix the AI tags in there at least).
> 
> Helge


