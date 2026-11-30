Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87058606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R8EsRrPV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=idTTuiWu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY4pb-0000d9-3b; Mon, 30 Nov 2026 12:06:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY4pR-0000Yu-TB
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:06:13 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY4pO-0005xb-76
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:06:11 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjt9H3116227
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:06:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 zFKF1rQWgY5naEi+yJzWBgq7UFu4IPrWoatGmbxUhrU=; b=R8EsRrPVCLDZp/AN
 iH50488Stabnbu17AUGFAedyVZ4iyUGl7E4kqhiMOo+UCzU6XPeOZVqOkkR59eva
 2aCvzL3PmAfuPQx8fKYitxKCIx24oe6PxamgX0VwntuE8q+cpgH875kbsXHCL9uu
 q0Vc1M86silrUuCY9MF31AhvKnTKIPw8CrsABdfB2ma8UKTAyzn8poYXnnACYkH5
 s79DYHBwAsSQi+kHkmM66lmxJyW1FfRYad0frgGZU8pcj2VqRyO+zeT2uB1iwK1S
 azebSsg9TnpFXunpcr+JRL4yaXqPH9TOy1XYjs2QUrA9E8eymGP4R8iQ6d9V57Ri
 zUr/uQ==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com
 [209.85.167.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndt3d4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:06:08 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id
 5614622812f47-55bf11583d9so10427186b6e.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796058367; x=1796663167; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zFKF1rQWgY5naEi+yJzWBgq7UFu4IPrWoatGmbxUhrU=;
 b=idTTuiWunbu8C8TP5EB9JklSJ66vC7CL2BUgjdykMe737cGredTFnqA13LDEza4H+X
 fsGAygnPxf8BsW35+fN2LrTxW+YIQBATxL40xCU0ytrwWKt0zyrezdvhYzW/zdXACNBu
 S2ZBBM8RTerc3Qnl+TAn1IHaQCKj8++x1aKCK/c6Ypendqh07w7dogxj0YRUxVF4BGSy
 mzMI3XM2OC+3ydnWfuUgqemigIYBxydveYXqLAlLBiekTpSufQKfPPwPHl2BY/k+o6Cv
 bO4GJ30eAHmDhhsWSVybZ+trlj4ZPs486/FRfvp+z2IqJtlr1NE5G9sawVLOhtbo+7FC
 EA1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058367; x=1796663167;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zFKF1rQWgY5naEi+yJzWBgq7UFu4IPrWoatGmbxUhrU=;
 b=w2TNs+s9TTFd58Zat4Osnq1dOsa/REFC4k9eZT/Sf4BGAXX0qNqI0N1T4kiuea96s8
 QvG6i1EDQskIEfyzuXAj5SpQZvFD4gEb+lXCk/CyudQ8p5+5AAuDkFgdJFm80kn5/iWn
 oDfGFuPXEgApfvMu0CBPFc0XmhLz1IqjpBXiQdGHsz4WuHnyEhvfgvOEZ0TTnNeAQPqJ
 mGZdM3NPTWzySltvMHjqPr8uU1iqFMl0puMnRHzGdSFmKwvJuP3ObDEkp3KCr3buk3J2
 DRIJehiH39yFJhg4CPX7iX6AdwSqrWyKqt46DhVmA1QAOLXo3a+/DYwOUh2T6uhq0jRT
 mJdA==
X-Forwarded-Encrypted: i=1;
 AL+hErE9mxyFYqhkH6Gu3iwH7RZ748ZazZR7YkO0Jt0bR5n5kIdfeFgLRg07hnxoviC6ZZCsyy9CMFqQ0tGX@nongnu.org
X-Gm-Message-State: APuU4Z/r8rc6Ia0KCGwAOdT+BGH95fv/ibvkRaDyyDKpCJKKc4esxXK2
 7Y0G8tUAh/NOXDE31jh9vGLw6GZoJMF3ioy1RcGI/h5LmAyeu1W8SHR/ueH66iFc7kyHFV+MNjH
 zdz+B2//Pf8fkRxhP4siXQk70lZcuT/ckiLV56oVA1bCRHV3v4UgeXrHEKQ==
X-Gm-Gg: AZFdTZeCKkwGokws93g4Ieztnv1Hd1rhB/3ApAdt46b0idQYbuZffUCegLikDAUKsdN
 +L5Muu3y3f/oSo4Kj7LHTXWxAVRxOAUgDf4egrgmDT8h5A8PYemDdWby91w/ijCbqGd5sUPZeAF
 lPq3YfOrFmhfwsSeJJVgm87WA3Ak5sty35kXgU7JBhpcorWUDgjfzvtrBP9lvnrl8IGXD8pse/x
 18AXv/JI5GwtdApjUVOww+ChgkHK25i9iL0aMlJFDYHdyi7Z+H+F1GtfNtozRO2H2qLSARRuqeQ
 oEvrQDYnZ06OQCZztMiMigIACVvQKHQ07wTBz6nWZES8uwM67nLyiTZUbidneYn3jS7vAMor5qv
 V/Y1nEmr33B6ru05WK61EYwfuNFql6zpvKOuX325MohNcRwmjEFZ2a29z20Fj1K/R2PaHbLFH6c
 YSX6+d3LwcQywx8/AIe5rmOtkKncwWCt0=
X-Received: by 2002:a05:6808:6711:b0:4b8:4703:db92 with SMTP id
 5614622812f47-5797ccb3070mr26395282b6e.27.1796058367119; 
 Mon, 30 Nov 2026 09:06:07 -0800 (PST)
X-Received: by 2002:a05:6808:6711:b0:4b8:4703:db92 with SMTP id
 5614622812f47-5797ccb3070mr26395249b6e.27.1796058366654; 
 Mon, 30 Nov 2026 09:06:06 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a680355sm54122043f8f.27.2026.11.30.09.06.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 09:06:05 -0800 (PST)
Message-ID: <f67f1bb3-e32d-487c-9c1f-6d3e5e97b053@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:06:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] hw/net: at least one TX queue and RX queue
Content-Language: en-US
To: Andrew Nguyen <xmphyr@gmail.com>, qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>,
 Jason Wang <jasowangio@gmail.com>, Karl Mehltretter
 <kmehltretter@gmail.com>, Peter Maydell <peter.maydell@linaro.org>
References: <20261128-4729-out-of-bounds-rx-interrupt-idx-v4-1-039f71402977@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261128-4729-out-of-bounds-rx-interrupt-idx-v4-1-039f71402977@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0dad00 cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=p0WdMEafAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=-la908hRZUKJxAZv-xQA:9
 a=QEXdDO2ut3YA:10 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-GUID: pN6iWhV0rMFDy8VYey5s4uIqJZAcrW-r
X-Proofpoint-ORIG-GUID: pN6iWhV0rMFDy8VYey5s4uIqJZAcrW-r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfXwKPfvGU/5tZr
 v/q7scn17gFfNe8YiCoOVO500hrS8pyHQ1K7Q77LPkEaHlqfEYSSYCdpyUffy69XWtuIzvGL775
 DdZjhrenQc6akb0WVJA6hGRqVQQBiyc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX3gwodnSO4oKs
 bhpRcd6d2JmqIq3/bl1eOdb/0hq3pJczLH5/X6cdaIzSbc8gOirIEuS1s9eacQia9LjqzX8LY0u
 D3I3TiGmrFiZST8nvm7RWpLUQ+SUcKKLuxbzzDfvrRCvyudGlGk1Aniv2AB+3ku5eOTBf1YztPC
 8XZVuzYecAkPuEv+3+SjTntABFjJPg6nbNXeIFkpty6Rp1XJ/ebT7y6qj9XxE/pkrXRrphyJz7T
 WthaNtdwjNw58HDKr38EiWaClmBzeMSpJhToBk1o1B5/AqNrIx9n/BCPJM9Sw1ivVWdSfsCUVs9
 oRsALGD2T0GlLBV91/RgS9a4h4fBCImpvTOiH82FlogyKXlAiWA2B++6LOMQRFXOcJ+xg3zU874
 a9TW61F1zPgjonnvogu0yTjWc9BYj1k0puNkIBNWZIOjjLXD0v4PjiOJuXFjr5Vyv4go6yN0Zwk
 5NvYjsFfC620Izr8HvQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300068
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

On 28/11/26 07:03, Andrew Nguyen wrote:
> Previously, there was no check for a minimum number of queues when
> validating a VMXNET3 configuration. Therefore, a migration state with
> zero RX queues and zero TX queues would be valid, meaning there are no
> interrupt indices to validate.
> 
> This change will require at least one RX queue and one TX queue. Although
> there's no public specification for the minimum, zero queues just doesn't
> make sense. Guest software doesn't tend to program zero queues and other
> parts of vmxnet3.c implicitly assume a non-zero number of queues (e.g.,
> vmxnet3_indicate_packet():1052).
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4729
> Reported-by: Karl Mehltretter <kmehltretter@gmail.com>
> 
> Signed-off-by: Andrew Nguyen <xmphyr@gmail.com>
> ---
> This is a resolution for issue #4729:
> https://gitlab.com/qemu-project/qemu/-/work_items/4729. The issue is that
> a VMXNET3 configuration with 0 RX queues is loaded. When one of these RX
> queues is accessed anyway, say, rxq_descr[0], it could have an invalid
> interrupt index that was never validated in the first place.
> ---
> Changes in v4:
> - Edited commit message to be more meaningful
> - Link to v3: https://lore.kernel.org/qemu-devel/20261125-4729-out-of-bounds-rx-interrupt-idx-v3-1-18d377f43be0@gmail.com
> 
> Changes in v3:
> - Deleted the v1 commit
> - Link to v2: https://lore.kernel.org/qemu-devel/20261124-4729-out-of-bounds-rx-interrupt-idx-v2-0-cd18eec4f369@gmail.com/
> 
> Cahnges in v2:
> - vmxnet3.c: undid v1
> - vmxnet3.c: when validating the queues, not interrupt indexes, check for minimum of one
> - Link to v1: https://lore.kernel.org/qemu-devel/20261115-4729-out-of-bounds-rx-interrupt-idx-v1-1-164891765f6c@gmail.com
> 
> Changes in v1:
> - vmxnet3.c: changed the RX queue interrupt index validation for loop to a do-while loop
> ---
>   hw/net/vmxnet3.c | 9 +++++----
>   1 file changed, 5 insertions(+), 4 deletions(-)

Queued, thanks!

