Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5343A606A32E
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 02:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TlLWwlS6;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SpyrcpHh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcvmr-0002Fn-VI; Sun, 13 Dec 2026 21:27:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcvmi-0002EE-Q1
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 21:27:29 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcvmg-0005F7-Hj
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 21:27:28 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE01DEV1852985
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 02:27:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 N/kwZji9IQUFH72UYq702vfM4xzUW26WpM9D9rOXOZc=; b=TlLWwlS6S+KPbhiW
 g8JZ9xOUlxUfPac3z1DWWUuJ6zDaxemZBSQOJnS8GOpBou62uRTkrGrbee5gR1Qz
 buNYzSshZJAPZUDaua88XanIzRMNIJ4hzq7p6bkdftGL886SJGf6pgfJ8IzyXV1w
 NuooED3uEnqTF7cOXoktOGpsh+cm2AaxpVcVDLlCrh4RSgQXqtj/Zotx2wobdf/l
 31fqW/YSLAbSyVoYlnIxoA7tp6dm56QHdunWjPFyrtH9nap/NtFIOd0SW1fpDhfB
 O9XIhUNmTt+BXzszNcsgsI2+4Xa9W32/0Wj6Jv5eYI5o1X2utb7SohE1W8R0IOEu
 Gbx3RA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrm20w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 02:27:22 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-384c78aa0dbso4452321eec.0
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 18:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797215242; x=1797820042; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=N/kwZji9IQUFH72UYq702vfM4xzUW26WpM9D9rOXOZc=;
 b=SpyrcpHh3REFWyd2g3y7G2AVQVMJfjon9NLP96gI0CgUy39dlrgDPUErX076vqF0BA
 +6lMGR1iXVNJ3MsGDhWmkBT9f/UGTy30gmuLMAgoYTEabW38VsymcIB2mHHZ9o4j/U/a
 CA/KVPh4D6/UZWjH7hMnLFbH6pc5bGbInPfLNwr6hzJupXhf2RY8gzVs7EKb3q8Smb9d
 u3TbAeUskDDbH8Iet61D9zNK0PKg6kgF5VyYZ/+96qcKs7AWFJ5Zj/4JNyJPiLI5xv9Z
 ZGq72l/egcWHa8caChNVrmhUoOh6b6R0IJ6ru9Yfjc8wWqQ2LWfBJjePdk6Gzek4QkmB
 EA2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797215242; x=1797820042;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=N/kwZji9IQUFH72UYq702vfM4xzUW26WpM9D9rOXOZc=;
 b=u9AhxrcBv7c7RIBQWFW9rsdjvexmp/Tk2xn9CYXpjkkqxoY20tAGv71G3+tM5AKfOs
 +hn9lZYz4+KYVNWQ5j0H61f4RgMhknM5caLTbzzzJ1JMXgeNPc8LTIWtpxeBHokhBKfW
 xDCSem5zXHZReMPgs/PG6RpdYv3p0xppTTjbXPzLwOpdPcK9QRmU0Z2Y8Yr8th4H4U2h
 NZCtWH/qKo34MGyeigsWTd27/AApF/JbiokswTB/79+ihCZCK4zaemSJ+yMlV4Q9v3ad
 4IPDv7HKG6x+CWvzuLi0EUUu+ZFz07HSer+zYcZGQLTeg0EXXJ00KQBgDPFAvh4LwN6D
 FF9A==
X-Forwarded-Encrypted: i=1;
 AL+hErGULuANvyWOxFsY5glz0QaB7g6glqXkKdTNUckeACc1OifBoQmJGpSZ3lGw6jCXf9jVYK+0LhxjBIos@nongnu.org
X-Gm-Message-State: AB4q+uEjSyq3k8c6xr4O23QGmR0aH4fs5o52P/z6QCGtQtUMMSx8uoqD
 MszIXp+MueEFgOID3++MQoUYxFAL0b15rqIRiQ3fkYRURNrKbGrxrFcPoGI0FclSb7yxdPFlady
 SSiOGMoCxT88mB9lEkOclQXhRhYQNM+V80s11k0La8avf9zWLI8zAcHWNmA==
X-Gm-Gg: AZFdTZeC7g6JHSMdIm+JwkvokBDS1ynvv9NMdEWn7IxeWodD0eGRFWmnPFMPtxuzsXv
 jNdA5OQ0GsOhZIIIL25z+OSgXvSKR1pfuWNltGHsBcx6SLZ6SxEhHBYdtEmPuJV4KMV7MUcAq3t
 IYfpZkkiCGfs5xlWQsKfBCuxlWpmCapoybBfrYN2EkWE+Kv457uw/HawpjzuoamqtbS52mMp3BT
 oFUMMXXyuNi38ww0ljjM7zcX88hFwqLvTqivzP9vn36c+pDICxGJDfFh1C8AiTAIff0VSIXEEuw
 ubC7uduN6hj7iFTRhyilz73gGYc988ScY31I7OsXGGl+T5pLMGqlMyJ7409OpzaLO+JHyBjZdQ8
 3F/Ge/y02rb7U+km34cPhGs66Erie97BtzPjX0KyoXWFRzFxdeXQYmIQgypdOttESo6v6miULFZ
 ylmLPt2E4Ft3SuPHiS6sCjQ6sjzE0W+JtURgvcbvVXTQM/Gn+qqu6I
X-Received: by 2002:a05:7300:80ce:b0:389:d38e:935 with SMTP id
 5a478bee46e88-389fc964ccemr5442953eec.29.1797215241563; 
 Sun, 13 Dec 2026 18:27:21 -0800 (PST)
X-Received: by 2002:a05:7300:80ce:b0:389:d38e:935 with SMTP id
 5a478bee46e88-389fc964ccemr5442925eec.29.1797215241019; 
 Sun, 13 Dec 2026 18:27:21 -0800 (PST)
Received: from [192.168.1.199] (104-54-226-75.lightspeed.austtx.sbcglobal.net.
 [104.54.226.75]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76abdf4sm38500367eec.14.2026.12.13.18.27.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 18:27:20 -0800 (PST)
Message-ID: <135dbfca-47f5-4cdb-a17e-8f1dfa15f38b@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 20:27:19 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: target/hexagon: Add info tlb support
To: Sid Manning <sid.manning@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <CAJpW4SUWhZmq8ESjHjV6YRBP+kthQ7aifdDSjABYEnO7-r6jVg@mail.gmail.com>
Content-Language: en-US
From: Brian Cain <brian.cain@oss.qualcomm.com>
In-Reply-To: <CAJpW4SUWhZmq8ESjHjV6YRBP+kthQ7aifdDSjABYEnO7-r6jVg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAwOSBTYWx0ZWRfX1OpmxMuqAw+l
 xmbXPYnjdcMb3tbcHYU3LZi7HDXEUfHuFkGVome5u6ux760b9N/j9sdwPVHMR20mN6JzqCiJoCL
 /BBgnSwAQqfdhJfCG6rkelDbmfmSGISdkiKDpaYKIDeXzbvR7LeITbM+V1+EbZwsttp/6buXAm9
 kNbguVcYAuvuJWkNEF494Wdp0FvGsLZlK9YeH7RjCZDQyyuURw1IHGAWO2OPforBbzUMI/Cq7aV
 ba+DKKbSgzeKQiTs5Lg+A5jIqIgkS0tXN3yJlZRhMeQe5XYSPBoUIpLYxQzaUA7/wG3zmNJ2UCv
 bqn/TnQKACuH5bZEx4JPUv+O80K6tA72RFz56FJHanZfr8Nj9GRqhEszLzR8miINB8qaTn4Ckbq
 dAoQ+whmXd4xVHnS1371n6C64Cgv5/xTjKoYXBXeP3Qh5m0yiUzx1OZrCCRf1iWdO7QMTflujXh
 DIO8emEQlnr5GjaeKYA==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1f540a cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=x6rl1zRT+JsLSO7OGbGBKQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=bV2GCoOGJtgsM_CUTOwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: pTSyNe93gUkyeOSVGIavjspiXE3_yEiS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAwOSBTYWx0ZWRfXxffFRZQL8kqe
 nEjreot3FGk2WBN4stcERVucPm7YaFQeehF+Z4mNabhESQcQVo2KEPJLl2qQ1HvWn0taDuqjQrP
 jp2k51bW/xKPbUYvpqa7K5X2G2nI+fY=
X-Proofpoint-ORIG-GUID: pTSyNe93gUkyeOSVGIavjspiXE3_yEiS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-13_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140009
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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


On 12/11/2026 3:21 PM, Sid Manning wrote:
>      target/hexagon: Add info tlb support
>
>      Expose the TLB contents via the 'info tlb' command.
>
>      Signed-off-by: Sid Manning <sidneym@oss.qualcomm.com>

Thanks!


This is queued for inclusion in the next PR for 12.0.


>
> diff --git a/hmp-commands-info.hx b/hmp-commands-info.hx
> index 2695ff04ff..a41f285d18 100644
> --- a/hmp-commands-info.hx
> +++ b/hmp-commands-info.hx
> @@ -193,7 +193,8 @@ ERST
>           .help       = "show virtual to physical memory mappings",
>           .cmd        = hmp_info_tlb,
>           .arch_bitmask = QEMU_ARCH_I386 | QEMU_ARCH_SH4 | QEMU_ARCH_SPARC \
> -                        | QEMU_ARCH_PPC | QEMU_ARCH_XTENSA | QEMU_ARCH_M68K,
> +                        | QEMU_ARCH_PPC | QEMU_ARCH_XTENSA | QEMU_ARCH_M68K \
> +                        | QEMU_ARCH_HEXAGON,
>       },
>
>   SRST
> diff --git a/target/hexagon/meson.build b/target/hexagon/meson.build
> index db65edcba5..c352061c02 100644
> --- a/target/hexagon/meson.build
> +++ b/target/hexagon/meson.build
> @@ -319,6 +319,7 @@ hexagon_softmmu_ss.add(files(
>       'hex_interrupts.c',
>       'hexswi.c',
>       'machine.c',
> +    'monitor.c',
>       'common-semi-target.c',
>   ))
>
> diff --git a/target/hexagon/monitor.c b/target/hexagon/monitor.c
> new file mode 100644
> index 0000000000..242b12cdc6
> --- /dev/null
> +++ b/target/hexagon/monitor.c
> @@ -0,0 +1,25 @@
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "cpu.h"
> +#include "monitor/monitor.h"
> +#include "monitor/hmp.h"
> +#include "hex_mmu.h"
> +
> +#ifdef CONFIG_HMP
> +void hmp_info_tlb(MonitorHMP *hmp, const QDict *qdict)
> +{
> +    CPUArchState *env = monitor_hmp_get_cpu_env(hmp);
> +
> +    if (!env) {
> +        monitor_hmp_printf(hmp, "No CPU available\n");
> +        return;
> +    }
> +
> +    hexagon_dump_mmu(hmp, env);
> +}
> +#endif

