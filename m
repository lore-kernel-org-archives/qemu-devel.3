Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31881606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 21:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IDbCmke9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aJlVNjt6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcrLN-0002b0-7L; Sun, 13 Dec 2026 16:42:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcrLH-0002Zs-Lu
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 16:42:54 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcrLF-00047u-Lb
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 16:42:51 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BDESmXU3696573
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 21:42:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 bnFlfGVCdj1yIyiOUc3tTDu7hFoQW8ruLpKxe0N9zI8=; b=IDbCmke9AkrgEPGn
 nSSTIou8pyJwS4Ysq54Ac4BMU1GRMytfDG8ncn6yYZAQGVdlp63X9nK/VVPWVmXF
 eJmrOD3t9dI7QTxmc54nefQKODf41VuM5QWAHs98y+AzQifHAiws9kIBkwnpbqqe
 hyZTFK6GVfJRa01HLKCHt08vvtZECgjQK2Sp/wID0DBY7RU7DApPAzmYH/ez05yF
 xx4tzmjlLdydd6v7ydsQUWT4b90RH/mhQrVfaX2RQ8RWrDE19z92UdpmrkqVvuTa
 IgFmE0yH/8iV9BNhdRHE/9O85xiPg0LkjQQiMowcLvft8aUO1rkNJvlu0JcmjVV+
 qxjllw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygtbn73-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 21:42:47 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5364f562140so46863291cf.0
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 13:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797198166; x=1797802966; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bnFlfGVCdj1yIyiOUc3tTDu7hFoQW8ruLpKxe0N9zI8=;
 b=aJlVNjt64B2CRwYhaCTHMFN6zB7zMOR3OEkqvKyKLDWN291N1bRSm3ZhWr+uXOO/S0
 tAXbn8Nud5xzgA5kV//EkCIbCVSwb/xcVdvtmc5eQlm4kI0kcRVaQHeaCYnWu5XbXnN1
 sgvL03ZHqwMnukmiq4tebdgf5kjZ/Uul6uH60iVG1ptz/cKH8O/Fxy3zYLRLNSKNhz5W
 Dj1bQGAJhZ+SIwj5cX+3UUPfubiKqdf2dz5ufqQTEZuy+6dftDjFeZ2KGOEwkjVVRrvu
 19FvA+j9hKCrDOqGAveprod2Jz9M7WiC6Ja8xaWGUNNm+GM2c4xbItgE/vMQCJcp0JbK
 dmVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797198166; x=1797802966;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bnFlfGVCdj1yIyiOUc3tTDu7hFoQW8ruLpKxe0N9zI8=;
 b=MjA4jBjbWetNkv5b3e+7RQR4w9pgI6mNwT/8BEfn+zqRyca8QNDVHsCrBu+UzTD2Jq
 bw+ATIRXm4Vr3+pBEbCHmmYrNOufFeltQTx9LXxBuZqopPz+FFT1xGw+MyjscMX7varU
 1l8zoIzdl6ArmUBKLzrpeR9huIDGDvtumWXq+JI5PeXiYzbn7mQmth5uBQN5cFMT9ZKi
 06g/hzue74fLsOBXEoZqygdXe38/Zqt+360R00oXcKSeFB9YdxyyUwyyGp+BnG71+Akv
 RZc91bDHHJIDEQgPwXMuzJIwaoo3ETDOJvTq65fiQtJcjYYnm9x3/XyAZDZNrwpcGyxb
 vF0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFM5+vn286vXztbM34mBMLnlHnqtAzh+7Oakd3/iqq5V8+mE3uwLm4jcFIVAfMX8tbpmKe+fTcaKRPM@nongnu.org
X-Gm-Message-State: APuU4Z/83zlsjAmm0kBhaR1V45khVDOspXcmy5ajP3FbTXNVNrxiWWpI
 ndp3FJLnKrbb1ACdn1Bge6XpgZteUJOTqm6Q4HG4JRUPnDI6R2bxtQA7eI5Hrz/dno0ZuEmEM3W
 XFwgzJU8nW8863ti++IFxhKGOBXkZ5SkGqDqqJRrqT58t5DvmrNTAXD5rSQ==
X-Gm-Gg: AZFdTZfD/mpWW46etZlGGGGCCGnZGUbH9nayciG/7fy4eXEFzma58oizDTva2rqV8ws
 TIdbu29TEQK9POlYwtMAbsBLG7DHZ1ycqiD7TD/UfJFoZWT3AAgxTdFvG5J8uUHGp6Uj9PIX6H/
 xGwbr+nb3KpF+t4kIsCQA+JgukuN1P4scI411aLUVjGqcNyjHh6kKUS/fFvy+ExQyFlmtAb71zQ
 Odu4D4nK3UKNk3tdCtI0KdFKC0tYI7K6Ay6Dnf+Cutt5a4tIO2rsBExUz/PIngutYqDPYeua8HS
 vhdKVBwOi9B+cnTXIubT8HfpqrgvYYrl4RGaSvveV0OepGU0AiKicGeVpCnsjrStaLmOf67LNdm
 g/fgLMTO03W0IKIbMwLa86+P4hUjVjzym0BAEDofLYE/6PQqJQnYDCOeLZnyZBRi6bLpSNrKSFx
 FILbhoTqw6xin7PjlDLA==
X-Received: by 2002:a05:622a:1a88:b0:536:6fc4:41fe with SMTP id
 d75a77b69052e-55ea6b5c0famr99445551cf.29.1797198165802; 
 Sun, 13 Dec 2026 13:42:45 -0800 (PST)
X-Received: by 2002:a05:622a:1a88:b0:536:6fc4:41fe with SMTP id
 d75a77b69052e-55ea6b5c0famr99445251cf.29.1797198165352; 
 Sun, 13 Dec 2026 13:42:45 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64cc9ccf2sm5721401f8f.41.2026.12.13.13.42.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 13:42:43 -0800 (PST)
Message-ID: <242214f5-65f4-47ac-b530-6df5ed70eadb@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 22:42:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] gdbstub: avoid reporting stale register values
Content-Language: en-US
To: Richard Henderson <richard.henderson@linaro.org>,
 Florian Albertz <git@rlnm.net>, qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-trivial@nongnu.org
References: <20261213-fix-gdbstub-register-request-v1-1-65351dd71e95@rlnm.net>
 <9cd387b0-0719-4e4d-8e4f-84e5f0967c51@oss.qualcomm.com>
 <f4e6c11a-17db-49e5-9df4-acbd86f507be@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <f4e6c11a-17db-49e5-9df4-acbd86f507be@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1f1157 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=p0WdMEafAAAA:8 a=VwQbUJbxAAAA:8 a=vn0uIduhAAAA:8 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=hRR8YVeGok6tQhmiX5IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=p9KQk5zEyKAniJv7wgcL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA4NSBTYWx0ZWRfX3XkNEDJhaeXD
 cTMr32JAnIcouZUQybJu7P6Tqr0XVA7icOypsEvHm3jLpBpGXVI8bWypxYSb9X+euR7dLoHgPs0
 13h+VTSMkX3mmrhP4rC+4fKZ4/ZeUZ19R0KeWEIQaWHti5sfLVa9nXNHTmJ/XuefmeRtH2Pwrp2
 mgLnlYrslIJrsK2/zX0h+7oc63EgZNcGcdovDjsrJZCkIgFYBCb+8dg5bHzHU5peuFaDYU+w2uU
 YR8rtvBZQf774JQTJCdYrgO8j7mVZGL8+2h38sJiCI7cuYjm6vaANYq+p050bHSkdNrmdTpqV/Y
 8ZZUpnEZe/278NrW0kp4IYNff1+YOQcLRYNg0xlS619oMf3A4ExatFR7m0t3f5gT/0ro9gSrGN2
 RnYwV3PrReHDHz5NGhbPe8QKGi6odKvVb4qejeCa1ChMdxZwM3NmS7R/cM6EGu+wtTwKRPUf0ij
 GFzfOmemDWChMIuxKlg==
X-Proofpoint-ORIG-GUID: 0vuYf8uwmDvY8MZZcFKevGfIWFpVS5c1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA4NSBTYWx0ZWRfX2to/pp5lmoq0
 H5jkqI8bpLRGcfQolNuKJqtebOCSerne0Oe8tVav+8StNbPHMK+jPUtbWShEP333WjGTxLph7oV
 H0hy4qysnJelEGl98hA2RzqJQjiemQg=
X-Proofpoint-GUID: 0vuYf8uwmDvY8MZZcFKevGfIWFpVS5c1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130085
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13/12/26 20:58, Richard Henderson wrote:
> On 12/14/26 05:04, Philippe Mathieu-Daudé wrote:
>> Hi Florian,
>>
>> On 13/12/26 12:22, Florian Albertz wrote:
>>>
>>>
>>> ---
>>> When connecting to qemu using the gdb stub, the lldb debugger uses `p`
>>> messages to retrieve single register values. This is in contrast to
>>> gdb, which always uses `g` messages to retrieve all registers at once.
>>>
>>> Due to a missing `cpu_synchronize_state` call, qemus handler for `p`
>>> messages currently reports stale values, resulting in broken lldb
>>> behavior.
>>>
>>> Some additional information (including packet logs of comparable gdb
>>> and llvm sessions) can be found in the linked gitlab work item.
>>>
>>> I failed to add a test because as far as I can tell, gdb only sends
>>> `p` messages as a fallback and I found no easy way to provoke it to
>>> send one inside a test.
>>>
>>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5157
>>> Signed-off-by: Florian Albertz <git@rlnm.net>
>>> ---
>>>   gdbstub/gdbstub.c | 2 +-
>>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>>
>>> diff --git a/gdbstub/gdbstub.c b/gdbstub/gdbstub.c
>>> index 38fe56a5d3..b5b4984948 100644
>>> --- a/gdbstub/gdbstub.c
>>> +++ b/gdbstub/gdbstub.c
>>> @@ -1247,6 +1247,7 @@ static void handle_get_reg(GArray *params, void 
>>> *user_ctx)
>>>           return;
>>>       }
>>> +    cpu_synchronize_state(gdbserver_state.g_cpu);
>>
>> Indeed. Someone also sent a patch for it and we were waiting for
>> a reorg from Richard.
>> https://lore.kernel.org/qemu-devel/2a5309b5-41af-4166- 
>> ba03-67bccfcdea18@oss.qualcomm.com/
>>
>> Richard, should we proceed merging 20260920023640.1861-1- 
>> bodenrandin1@gmail.com?
>> That would be a 1-line change for you when rebasing your work.
> 
> What have I got pending that would have been blocking for gdbstub?

"accel/tcg: Use IntervalTree for breakpoints and watchpoints"

> Anyway, sure.

Thanks.


