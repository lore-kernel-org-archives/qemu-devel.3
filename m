Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA98606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqC6VweV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNeFE56B
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xduJw-0005qD-RL; Wed, 16 Dec 2026 14:05:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xduJv-0005py-Nn
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:05:47 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xduJu-0001f8-8k
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:05:47 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGFpFqh2019242
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:05:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 C+Co9vt+UvRfyD5jvdUolNTIEZWCsqAV7OZ82wGTOEo=; b=BqC6VweVm/wSQK4n
 ARsT7Z8oRGIxhiomU+mCPXDGKJbe5PeT3FhTqdwE/dxhLiI3uohc5IaD+bsV1Y/B
 smZKBO46qPxb+SDeKvjiZWTR6dUtvdSyKght9rrQolQxNEV31uscCcCFbFzdeiZl
 EusRqC+ikLgmiJd7mcmLm4qErTidhBc7Ky+GGA9Fe2L+T1H2f8rGUyIQyEKqNGcX
 yv2dQuz4li5UfiYzghvKn6wPw4+zWaAws19Pf6PIATgA5FaeZMhegwbmMbuJsybo
 BBT5rG0zY5UtfPFgrmitsscFIPsSEL9kwNSrWBxzsgSmbhQl2Bl3r6hKQtadourW
 57e14g==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse7220s-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:05:44 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-9a18500f038so464770241.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 11:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797447944; x=1798052744; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=C+Co9vt+UvRfyD5jvdUolNTIEZWCsqAV7OZ82wGTOEo=;
 b=aNeFE56BNKg8GkosmxsRoUcuLlgrN9xRUsrVbfeZ/BJh2zbt1bVn7EDnH8tOSxouzC
 PzDqpJOq7nfZLybyFsEAC3eAxccb/9Yv4LJFdjIcdP51V3KqPWGPYug2sUIQ1NzzZWtQ
 HGznyK6YyvdEHoPLMNiZTjDtdq/LLpe0C52gBPnPBUh8+uZvTRB7TkYOq1ZZMBD9FZkF
 Kv9WoB7+8k94Y+Jn07Lva9G+xUP+ShPmb/lAWxX8KpiZ2Pyctcbz8mj28UofKP6vMq64
 jwxLBajxLzmEAXXHkejQYTCJOEjLu49O1RPWKXtic1ZiG+j46e6K1vRqWHr3U4eGgnaq
 aneg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797447944; x=1798052744;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C+Co9vt+UvRfyD5jvdUolNTIEZWCsqAV7OZ82wGTOEo=;
 b=qJemWdSYUzx2S7t2OUJge9SOD2oRa3bJlok7wZEmiFsWrwqLZ73O/lLJDiFNMiLDlB
 Gsr5LTlqMBbIGgsY0XktwUMK8OAO+a82Y/w/Cp60LML4L95oUnuf+9qsSlRiCgWFsSPj
 xbGbxGvy1WS0LVHSOkqb6JlPnIm5ekDZCW9VBdftKnwDJ9PVw+WJyTIchPk5TZtlRWIn
 DwEiCQHJ+ktd1zwdwUKbWDrNxU9C85zOlDNwfwgMDMtFJBRMWFZPwcK5TMIhxXzdxLlh
 rL4a2vNVGUk9ihAB1Y04TV27ommaMQF+18s8/kFScIR8usDMv+8wu3Be+U1G7rwBN/FM
 Z8gA==
X-Forwarded-Encrypted: i=1;
 AL+hErEyIxBTdWY1agWhnqT4qO0nry1I78DIaD4rrbeauAU6C/j28eEkdj/dXtWCjIqaDhF0WMXy1MgKPtHR@nongnu.org
X-Gm-Message-State: AB4q+uHtiTcpIM3rpcPiZXPQ2AxVYOjaYk8nXSyTSe1rytcuL0LpXvCy
 5+SXeCmfTbfNbki+ZCvtDKI4Y1vXp7RYmzNEtM5pZSL7BTXUZu99ba6vHCcINbuGG1WUtz8tVzj
 oaDrmAQyzvR6IVafbo2A2gHN1KNRpPy25G/aVoTD3RbM5WvkMTSKOQocWAg==
X-Gm-Gg: AZFdTZc28LCHBBJfNLOQIMvnqTKaRuc3agplm4nCPYqHCSWHBfzy+KuzlRil9m49Wxl
 QUJVxv8hAo+cffdX8eabkbTOuZUYNrRyY++QjlSIdWk5h+91hCGK4zzuIW7tUlEJG/Dxqce86sr
 oP5alxxjgTGjFfGDEyE6eKqX6p3tIU9OMWYJhqIAyK5iEoxxnbobyccxwMxx8MpvkN4LsQ81lED
 6NIXAErxQufSWOkcl3emI1QMgmogKB/pXlbHlrBi8+B/Y5eMDtt7LNtQEY10d3BXqIs9fzfvyB2
 mlGsb3X4Uuh+Z9ZCEr0FZo7wUDmU5ttGCu3/CVjlXsZ9wH97ujZcNL+88MjUD8HJziyPD5AnsCf
 sPI1XZ5lYyWbEqrxDJwpnccZC0GGl1GdlDtOxBzTWemtSxcaoRIfIOm/SfVMlwhwoD4CaQ7MQKP
 1zdyJkcQ==
X-Received: by 2002:a05:6122:bc4:b0:5f0:4596:8a26 with SMTP id
 71dfb90a1353d-5f1ab67d973mr2113792e0c.13.1797447944013; 
 Wed, 16 Dec 2026 11:05:44 -0800 (PST)
X-Received: by 2002:a05:6122:bc4:b0:5f0:4596:8a26 with SMTP id
 71dfb90a1353d-5f1ab67d973mr2113750e0c.13.1797447943544; 
 Wed, 16 Dec 2026 11:05:43 -0800 (PST)
Received: from [10.111.129.99] ([212.136.9.21])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef5edbsm105511966b.77.2026.12.16.11.05.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 11:05:42 -0800 (PST)
Message-ID: <ffab888b-3bfb-49e0-a1c6-d36351aaa442@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 20:05:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/15] hw/dma/xlnx-zynq-devcfg: add a mandatory dma link
 property
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-8-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208225801.1458801-8-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfXyhHXmTK3B28L
 09CdbOpHPzLMoWfVRhQ36dgWX2M1ZG6s4H3n2yx0mfNYEHaiK+0ETmTdqsPz5KUYmlTBMjr1u8b
 l1yvfaG6QxWPoxbdrBXq2ji6WWPGQzs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX+XbCqPIgIwgY
 2iL2qypWjrjwF+P81u8ZJCRfQg2PaaJLsX24HKLuihrfoeX8Paqc1RQOk9PJsuPOrDH9PJa3REN
 CTabu9FZ6VYBJEIt0kt78Kn+tqmRFmx0tBE+3UomKASWTgCMBEqHErsEjhqvPKA3ms6Eb1Jsnfw
 TDsWD/bY/TkvEM0UTqdzh2P68+g0ZE3uDBIGC1dvwTIVrMY+F7PjsAwWI7KuAXjcrDVGJatq4vK
 1wsNXGxfvv7OosmzKMirDi+X0DXOXQvG096BY6Y5K0ZZU/YC0+mOqfsC4y8rtkXRNCQihC6kkgp
 rmA5f5zzI7mD2FRAL2vb2fcm1WF9EO4Uj+a4Ubi6K0JT8rDDcMINtt7sbfgykycI6QV3Kux+vAq
 Hksgg2eDOkwCTxO45e4+99oPDAgBZD/R3eUHAWx66HL6X+WmOsJ7PPCdDkrxSivASicd6j+c/ah
 0mIL132lubqAaHkD+4w==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22e108 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=/bviTfK1dmy+WGcHzWQ0gg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=1tSEMpTH9XP_W59IOagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: EjzonjWAYYpy3AB2gflQrUCg0WhX9jeP
X-Proofpoint-GUID: EjzonjWAYYpy3AB2gflQrUCg0WhX9jeP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160076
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-08 23:57, Pierrick Bouvier wrote:
> Instead of accessing system memory, add a link property for it.
> As the device is not user creatable, make it mandatory, and set it where
> it's used.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/arm/xilinx_zynq.c              |  2 ++
>   hw/dma/xlnx-zynq-devcfg.c         | 15 ++++++++++++++-
>   include/hw/dma/xlnx-zynq-devcfg.h |  1 +
>   3 files changed, 17 insertions(+), 1 deletion(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

