Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0BF606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 02:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wiz8nwD6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmXmdORq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYDWM-0002yH-7i; Mon, 30 Nov 2026 21:23:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYDWK-0002ws-HS
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 21:23:04 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYDWH-0008Es-Tf
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 21:23:04 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B12L9HK024667
 for <qemu-devel@nongnu.org>; Tue, 1 Dec 2026 02:23:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 KgES7stjCStHq7uzssoSmcS7FGkb1+AuaMkKx+YWwnk=; b=Wiz8nwD6a1qr5eb1
 dGnM+s/2Or/k6Eiw7k7ePDQkeCWI9TX3Nnbij//O2syXM60sPOLsWLAS+V0y/WPm
 EgmzGw0ItVSbhB1Kxa+dOPmH4ALBLXum1c0QiF3J9d2/muFqJZk9g30oescTqjNs
 sOTbaEfDv6oi8YU62TV3nJWmTCzYUJqPSyoVZPbALdXzLy/UBhTH6KkbrOz3B5ZE
 ma0dhdtJsw+zFgFXRFcs0yQ24QQs8KmuEfzXjosXCJ5uBhkjhAtqVzpUQB0Z/qfv
 Pp71E58rmvMqP0nFjaUgDKk5YD27tjBIWQ8XPD1+4HM5Q5TjX+G94h5wqzj6B3va
 Edpv0w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgs7mh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 02:23:00 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55d2f5f1e1dso151471581cf.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796091780; x=1796696580; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KgES7stjCStHq7uzssoSmcS7FGkb1+AuaMkKx+YWwnk=;
 b=hmXmdORq/IdC5+lPagEhDI0yUK8jFUy/LTs/eDOLiV+cu0gJ2r0pEcUFxen59o7R8m
 CUOf7eY5LCicB4MQxjfttf2z3DDBD7CufHmgCQL3ICgsba2DRs6JvRRAGDaec145VsKR
 uKQqFQqEZFGl01gjx2Q9XCQ116zpKJC6Y603Rc6LNq+lHKWK8Gb9If8w8iK2v0sFzglc
 Vck78+dalfC2AVOBRdakvBga3ETxhHTD7pOuIjZYiA4M3S5Z/2XSlqsmLAROj3zn4c5N
 MZouuQwYhTWSx1Q0vbssWjGjJh6N+3/6NrWbNBSzuNqb+GRN7UbVg9SOaFfIaHYNgw69
 3fKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796091780; x=1796696580;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KgES7stjCStHq7uzssoSmcS7FGkb1+AuaMkKx+YWwnk=;
 b=ZvVLfpuRPyuD3H0cCvZdnAtBQrS+4y4Lpm0/Ky+DyHrQEY5l5eJw/tP9b9pLi+ialf
 UfLtXnoPk+hQLrQZDx4vVohWSaOGkV8MyLDWtTQgLOdsKFwA5xrU4m72BVw+MT6p67br
 zQTQTcpSL2uv57Ube4SX7RuGYujx2s/lh9+kUAADK8rEboJpdQ1HaaEdXwqyklo97FYt
 ghmSytSXV7vrdz5mO7UO93aWnTzQ18XUKhzvW41sFrN7qu9VyoOhmM7X26lmHWto/52t
 q/EhqQjxzC+FW7xZP22z1wM9NeqeqFwZWx2L76h+qhO5P7wSW124e+pwd8i1Qt0eFuSn
 AIWw==
X-Forwarded-Encrypted: i=1;
 AL+hErHZwfIrTJSNfJDL1S2ZXZWhG77cuDghrMHhtH3xk+9NkIu0PClkMqMHG8fjFrUTFZZ2oPDHrzjSSA01@nongnu.org
X-Gm-Message-State: APuU4Z/tYOCtIfy0W78Pvlhxb0ISIpcIyg4VekuHAsqCKEWEf5Huoktr
 2ywZN7PSyjPTzbRpzr0NnaRVDDOYD+PeFIqRhbqwKj74uEIMamr4m0b8pFn1OVIVEdGSxZCMJnJ
 tklL0IOJYPT+TPPufP/nJHlzp2UR0/F+DUqRSmFKGllFn+FqnPITVBe2OfA==
X-Gm-Gg: AZFdTZcCwHMbpY1flNKVby1hvdNOGEdTMTlTOQmgmo6+PettByndKT0Bjtevrc+USXf
 1oXwAKYd8uBCXEYgkPEDrmMkSOmiD8TBmhg3WdqMzjdn+T0uwF5u2/rv4SQuz1ludgwlyQBk1gk
 pZAFqRvoURq/ecn9V1skzQOvPi2zuorzeq4Hk6nMJdFhexNkFRf67rbHzGjJslWDDjQ1vensUrt
 SrChcb/jGavHeprTznyongp0T8lRN2vWqoixQIbhvHW8SzoQd8roDDbus/1LjS/+3mDoWY9YGp/
 OtjU/mrWQQfhuP+IqZq9J4LWj2YcXp0MsAkmQV+TAmVmLKJFYPdnzZg6bFhBy+wzj4hFl91RbxW
 FLiwKCBKbmuX06itXVmKNC6RvPKNHwHvgFHEDEpLhUhVOp/Bl+w1Jkdm3wEWVmFWkfSTINPBAGP
 +2u/CvtPmhYb6Rs36xmdH+K2+J1jCAIaAr6jcbN3+RQqEr+Hxwtdq+
X-Received: by 2002:ac8:5a0a:0:b0:55c:9c77:deab with SMTP id
 d75a77b69052e-55d76aa3550mr699933141cf.75.1796091779737; 
 Mon, 30 Nov 2026 18:22:59 -0800 (PST)
X-Received: by 2002:ac8:5a0a:0:b0:55c:9c77:deab with SMTP id
 d75a77b69052e-55d76aa3550mr699932801cf.75.1796091779285; 
 Mon, 30 Nov 2026 18:22:59 -0800 (PST)
Received: from [192.168.1.199] (104-54-226-75.lightspeed.austtx.sbcglobal.net.
 [104.54.226.75]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d78812968sm298401091cf.9.2026.11.30.18.22.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 18:22:58 -0800 (PST)
Message-ID: <e2b44ad1-a7d7-4dba-9e12-a1fe7cd18d45@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 20:22:56 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/24] target/hexagon: Use 64-bit TB flags
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, qemu-arm@nongnu.org, qemu-ppc@nongnu.org,
 Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <20261126233604.67722-1-philmd@oss.qualcomm.com>
 <20261126233604.67722-8-philmd@oss.qualcomm.com>
Content-Language: en-US
From: Brian Cain <brian.cain@oss.qualcomm.com>
In-Reply-To: <20261126233604.67722-8-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOSBTYWx0ZWRfX0Q9aLGYiP22f
 NKC1FxsP4C/KM8TOkRuMcfj2djWl9jUzj/Mu2+rLmllpAztGvbVH4Ovt+uv1T7ZXGwVnNo8jtAi
 v4Lx+hmfjRGQebQH9omI0dD4wItEMB5cgLKmA6D8H85zfknDMSBXGtN74JuSPkK8godrryds36G
 4v9zA/5cVJKpXPDkuQK4FI7iVi1DnPp/GJY5G/7E+8rr9pXXHFR+Hy+oSqUVtPvYecDaCfdEccP
 hklQWDWlBT3Ujt8lz9xO6CVjupnxTDEtUBKlzdsg2NRrgLdoifJ77EUXnZIAQAUtVQQFvZaY9s4
 OBu5dOPwvx2PyxYI5v2zFQ1mJEKVqicrD9cvZMA+9JFuvG86rDoqjfP82xjZce+BtXJDs//H123
 zdEYO8KogajDhwJlcNf0ufrtssyh6pTlkF9RqsulTXo8Z4SDeKJ5bAG+P9Qq+k7G+No4K2KumTn
 R8RcP9ncMhN47GaHzSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOSBTYWx0ZWRfX5iGWQ1VypE4S
 dm/A9xFDJ2OunBPWGSWhmn4hjGAsjajINMbKHgzKCgtqEBvFLNZvo1Caz6J3IO/KspKChuYZpnP
 qkN0HiY7BZYHuto5tSGL42Lzd+cb0U4=
X-Proofpoint-GUID: R6KKdo2Q5HiiCk0eemaIggT_eOide5m_
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e2f84 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=x6rl1zRT+JsLSO7OGbGBKQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=UZhefMT0_0haQvO7-pQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: R6KKdo2Q5HiiCk0eemaIggT_eOide5m_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010009
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/26/2026 5:35 PM, Philippe Mathieu-Daudé wrote:
> TranslationBlock::flags and TCGTBCPUState::flags are now
> 64-bit, use matching types for the values derived from them.
>
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   target/hexagon/cpu.c       | 16 ++++++++--------
>   target/hexagon/translate.c | 14 +++++++-------
>   2 files changed, 15 insertions(+), 15 deletions(-)

Reviewed-by: Brian Cain <brian.cain@oss.qualcomm.com>



