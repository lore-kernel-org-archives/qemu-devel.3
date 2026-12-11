Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B2C606A327
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jgFI79Ss;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FOVEQMCt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4Nm-0004JE-G7; Fri, 11 Dec 2026 12:26:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc4Nj-0004HC-Lt
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:26:09 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc4Nh-0005AC-6y
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:26:06 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuPKC1221020
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:26:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 znhUh3G8ta7/+9ZmwwomYB9Mlb5Tmz/MTf7lfDQKC8M=; b=jgFI79Ssxm6DlAC7
 mQ3RwmFjIi5W8MUmSazBNaSVlQagcezPAv0zuSafTdHibrJsdN0NPxdO2oUH4uUv
 1rergDxnUR+1RUPlpddVYjhbCIVey7zsmw95EUuyaMajsKhf7RRqBtsM2GGYa3M0
 NslbWusyARhYAzrY/C0mA9UUFyUvWT6K02vgFvN1yUmRU/KRLNj2xs92Tc95NlQs
 4el5X7Oo/uoPESCj7Cs+9DkTTziggb8pQI31dEwmqQ7aWx3NvCpJANdYHzvuKB07
 OfMRAJAExQPSS4y0mkxdHPjM4AYGjYQqX+LL8HR6zdMZQdrdOzjjfA94p84cAwk5
 iS/DRA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8jgk5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:26:02 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38355b03cb8so1127704eec.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 09:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797009962; x=1797614762; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=znhUh3G8ta7/+9ZmwwomYB9Mlb5Tmz/MTf7lfDQKC8M=;
 b=FOVEQMCt0I8UI6n+F5uO0/dllFoo9417iuSvObeB4qNZLOzc0G22LsTt3nPgf9P9VM
 Qi/FmVS6bnhk0P7knpnOxv5Mze0OLICR1wN4zs+j+gN9O5RRdA05UsfBV80RGcpFWWra
 kvv+E+CuRZVjX+DZy/tkHQNKhGaAzf54XN77xmP1GXGXjb0dEzPthAVmCkmQrTu2oEze
 VnX5G6f3wbDMDoFLSd5eW2EopqxSaMHrpBJQxz/HUIeWqYo5yDt1VdgCw0rPinUaLtQ4
 hqpZUm65y0oGv+EK9zbhxIY1oh0b9TA9CP3ixhF+YOewSUdLsYO8e73zJF1TBUZ44CPx
 Zwcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797009962; x=1797614762;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=znhUh3G8ta7/+9ZmwwomYB9Mlb5Tmz/MTf7lfDQKC8M=;
 b=0Rdzqf/qaW+kBhz/3LGerM4Y8eCrPO4Z9xk3MuepGtEappm4SB/Yol9/X6wnGf6O6Z
 Ru3SbRS9v7ohkTCOcjX44+T6XxPb4uQPLxgMUByUm0Hl505xKfMEaAa2ZAIPL5Lk2VpN
 S+b9UPtBMKyhKKKTNrA/gKrpTnKK0Du7mkVycvJ3UzyvCQZAEfjjR4KJOZLJfy1qCDYq
 slA779Wpn80paYEdVGxuqg1BhFdkK3U5+DoNoBIM0znWk5kwc6jcr4lxN6Tn/ul9xnaJ
 slYnt07Bedq2w+TFLHDf+V0zDwNmjJHMT9bRIdCECiZZ8lxesb0bBTMycAOYMNWRp+Jz
 s+1A==
X-Forwarded-Encrypted: i=1;
 AL+hErF5pFLuD3hmGvG0vzfR/z/I3Cnse9LKrc9EwiOiB5NE8S1bjd3QtPXwwnj33qy4dc0CC2cMkPwlIkFV@nongnu.org
X-Gm-Message-State: AB4q+uHAcdAXSTj2dlCl9wiuNCKOXmJpX8NyLKBvtGVLi4xmxtXBeXtd
 +QOskZFVpk21uBnRoPjiruO4f/tgRyVSrM3G6EzL/fhf4eXHz8eEJwYxhak0iifxX8X+tI9lx8R
 r3bKSzGHw7/kcZXYWxSNKCHlme3vHY+b96NPipvqaZyNgd/T9Nh5Dir9ndw==
X-Gm-Gg: AZFdTZeOg7jnVNJXUluxwcS/wBuvAzK+rTJ1xRvGwZfsXlqiHTTgHyqpIRk4sn31Qo7
 Me4MzMMhrF4GlW7E3IHyYNjDe0Tl6lj5ISLn1Sz8nESVht93CmIzRWOm7t9DHP2uSS0QfpLIrXF
 o/N33kVc4q9jZCOr7K3w/vmEHHzGVQIjpsh8tJkhZkUzjZ7Ju4cdCO9tTVbWg1GCTmI9iVgcGbh
 /LSUkxf7/1Lp2VX5OYuq42H3Uw4ykguhnXj2x3pIX3w2G0mSLCiRcl0YkmOmSqMPe2VsDryF4nH
 73SJNbQr3rJtTD+e7EBVOOT+UkvdLanECMFboT5ZlXz/ztEKtgiwbaM9Coc4ZoZVjrbtvrxWMmJ
 /jHhdhpkt/k6d+5Jbi7FbEJoZoru0+f4IW2xM2ciIyB39R8CKUtfo761i5+8ae6400F9jaP0HQU
 ARKj4wptcQ7m0wKlRXR4smcJGQzJ/VoxaW9GoUXz1a6L8=
X-Received: by 2002:a05:7300:7c18:b0:386:aa60:d560 with SMTP id
 5a478bee46e88-389e35db744mr2852254eec.8.1797009961831; 
 Fri, 11 Dec 2026 09:26:01 -0800 (PST)
X-Received: by 2002:a05:7300:7c18:b0:386:aa60:d560 with SMTP id
 5a478bee46e88-389e35db744mr2852237eec.8.1797009961339; 
 Fri, 11 Dec 2026 09:26:01 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618c3c391sm6796097c88.14.2026.12.11.09.26.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:26:00 -0800 (PST)
Message-ID: <a9d60638-b647-4bc9-b642-96c25345eb11@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:25:59 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 34/48] qapi: report target compatibility for machine
 types
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: Yonggang Luo <luoyonggang@gmail.com>,
 Markus Armbruster <armbru@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261211124026.1712681-1-berrange@redhat.com>
 <20261211124026.1712681-35-berrange@redhat.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261211124026.1712681-35-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfXzroqRULModZ0
 xCDdaycCbWQ/Di375LmHEvBjcrYFzALLgeEermrUdJ4CxMzyv7+KwM8MExuaawPqEXnblw+IE+U
 MGH2EczdE4ZCcxfn0ZgGIu26Q24UVfttvUPk6A+j6hJiyYnJ4ozLm+nHerZ4G5vvKThaU+gRcru
 uUi4sHiZ776KhPYBb44O6M+I9M776EhdZtY/EDarIT2p70cJQc8xMKInD9q27Dc8tIKYgy5jowS
 mt7Bg0P3nMWMqmPMz0938wJRpEfF9+GbxdkXY9MZ+uPB/HC458ApvE7CdDpMi/ORfHC1uSVRad7
 uqs8CO0NM67AddLhsGgKeyWrnd+Dtef1xj+LIS+v160DJa6K69qTtGqe3gsWXnQ80/Nzx3w20Ii
 bhHaHfZ0TWRh/DOnX64rBKV0xLYgXU41R74VOGk9hPJrC3kVmBwrhvBWK11arucG2pfWCitfwB7
 CO2UR5UKo7RH0Tspz/g==
X-Proofpoint-ORIG-GUID: RKYgj3DrL9R3ys_x3-6SZzEeP9zr9RH7
X-Proofpoint-GUID: RKYgj3DrL9R3ys_x3-6SZzEeP9zr9RH7
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c322a cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8 a=8zOmeUu00MbH6crQ3CYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfXyBuQAybFJQEi
 aYXFpzgxTzIEGjhNRz/pTgjdNSYDJxpTgpnybTSFuxMrL+Zd77f7iJehsX5c7uPNB9CEy4Wb807
 zvNNzny5pl1lPwGnHpAxVggKlw9ydKw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110069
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

On 12/11/2026 4:40 AM, Daniel P. Berrangé wrote:
> Add a 'targets' field to MachineInfo which is populated with
> the list of targets a machine is declard to be compatible
> with.
> 
> To avoid reporting redundant information for the traditional
> per-target emulator binaries, this new field is only emitted
> if no target is currently selected, or the 'all-targets'
> flag is explicitly set.
> 
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>  hw/core/machine-qmp-cmds.c | 13 +++++++++++++
>  qapi/machine.json          |  7 ++++++-
>  2 files changed, 19 insertions(+), 1 deletion(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

