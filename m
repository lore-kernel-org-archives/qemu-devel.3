Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F04606A331
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FBWxA3lF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X4BZdBj3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4bk-0007L1-W5; Fri, 11 Dec 2026 12:40:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc4bf-0007Fu-2r
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:40:32 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc4bd-0007NV-1M
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:40:30 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuRFf787730
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:40:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 hZGSx5g6Vm5wTSbRlgnaI0nBYj1YY4OS52ksRA77pr0=; b=FBWxA3lFWLqKfkrW
 4YULSs79InSo9PdYMwK79CTO9B0FP+/AYFn9nd+APuyxKh6mBeOTLjSZfxxo2ryf
 vTAX/k6QTmpA+CoM118yMMUR0pwYfj6hbR1x5L32dhh904MbgPQV0nD4g1mxVwiF
 oozdLoqwQ4HloCOuP8NbGg0F68LiHm+d/gBN//PbLpnpFn38RZDArxfRahp7Yd08
 7MaOkWHgtNiv3XNqOjsYXfyFlC3a1vAnCDv6Jk6goy/WKp/OwPC5OhTSpf97jPrR
 Pj9GvsNFNSjWghSfbsnFV8QGE97DeLeLmy7ocNCgATCug20TSIajsKpsvKdKXcMQ
 PwbN2g==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv2mbg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:40:27 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b5fdc87a7eso1144374c88.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 09:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797010827; x=1797615627; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hZGSx5g6Vm5wTSbRlgnaI0nBYj1YY4OS52ksRA77pr0=;
 b=X4BZdBj3p+8NorppELsxqvhIVdn+dtcL/NRNgXr07AVd2esr3T7O9t+7RZK4hKCoEa
 sn302gT56o4348+y823kUBR82Ou1u2l9n5RHC+eweFvMBmkemBT9OQbGafHAuGIToJqS
 jnda5wuoQHg9ofxim3eHbvATNeWCzWSaeGdpaI+iwivslvDORdhAFxydL1oItnS7nLdU
 ORarqkEUh+0iVAsACJuaLGMQ4nUcHlF3wlDwPdEyvwvsTZRE5KYQAKlhs+J1W7pcxWbg
 8VYRdiU0LJWRYXbQT8gMkOzZ37viGuT6JsmpkXYzxhyfi1q9ocOJdsSZJmxi047RqlQ2
 GW1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010827; x=1797615627;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hZGSx5g6Vm5wTSbRlgnaI0nBYj1YY4OS52ksRA77pr0=;
 b=02f7lG7CeRMA7JBMJGhdOXUK62tJ+1A6p20tGhxwUPh55bylkiiFzPZ8Q5LI7X5fcW
 wB3r5CNW8uW/PF6B3H3Wy3N40d9LW/RsYTCa9foSBBw9MD+AjX+jyGYPRl20G2E38zRH
 qO/1t92qC/j2FZXLdai0AoGpPVyjRAlFvqM4btUKoGBzluGE2KtLq8EQVgzbb5eFefaL
 /k/HnW2FUQrqtKcIB/6wd797mAFRpnaVkTrsbQD7suLHZRI9Jrg9BZxv4X9vXhXvcN9w
 2nAaFNdx/p9kSV4nPpCk2yLC0JfsSrQgwsPLiivUBVmz4a1oHnJZuvpQXNW0710Tu3lJ
 ax7w==
X-Forwarded-Encrypted: i=1;
 AL+hErGAgrbUajXo9uLLJMFGIass3ATrIfb37NSUjX0Zxw9n6e1FA51f9o2cB/hVVA9F2W2igaaMtP/Vm/BY@nongnu.org
X-Gm-Message-State: APuU4Z8ZsqrQAqBQLATFSZxEg7KPF254wMY6hX4LWfDlbgUzURgGBLFS
 llFmXdB7QylDxM/l6GW8jU56Z0UI4uRPJU2wp+hcp5mz2SyCouP7Ru0UZhn/1B8mUCYi4kmJRbW
 vc1QDACDB+t+OaPLcM5mldN0xWZc7E3RD2HPsbP5lxeK3VtOWHrx506JdAA==
X-Gm-Gg: AZFdTZchtzaoT8/kHi6oPV7kC2RSJgtowqh09vK5FIvjCYqLs+qAhqI1WhMQK7SoVxh
 8prSAkK/CVLjbZruxCFopYloDAyquqU2EL5a1WbgX/o3VG6mzHHkb/m8Cmr2DdqPMmWvCRBD3cB
 ZRAmVyYuT0W5SjzwIGQQ+bdsW+L/nTlVoxIeeBJDQsp2NBgmKEeXHllWDiy9+b8BIceqCUEkC5A
 YyM4OoZ9jWVEU8Q5aO0FFQA5/0I2+0wHw//erA3e9YfTmgzKWOC79dvH7x9gYsixQMP/bODRkpi
 xIaQZGlueC3Cyl4nnppz8AGiEz8YrFFy3K79k3xJgswYhI7NT8lRMLPOO/h3MaZezg10ErOyTb7
 QzbsfyxSAkHGQrkjK7buubaFPUYdQ/L1E8n/YBFqsZnAS49eMhFAqRl20obD7EvNfdFCxLUrtah
 8DLa1qdY1S8K4QxEFd7TBtoZTUr13IuLHtIQ3YAbDTgN4=
X-Received: by 2002:a05:701b:2301:b0:1a3:87c8:7efc with SMTP id
 a92af1059eb24-1b614e0c5f0mr2395693c88.39.1797010826778; 
 Fri, 11 Dec 2026 09:40:26 -0800 (PST)
X-Received: by 2002:a05:701b:2301:b0:1a3:87c8:7efc with SMTP id
 a92af1059eb24-1b614e0c5f0mr2395680c88.39.1797010826221; 
 Fri, 11 Dec 2026 09:40:26 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618c0931esm7898386c88.6.2026.12.11.09.40.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:40:25 -0800 (PST)
Message-ID: <76fb0d05-60e9-4f84-b42e-b7e8ad2f211c@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:40:24 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 35/48] include/qemu: add QEMU_ARCH(...) macro
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: Yonggang Luo <luoyonggang@gmail.com>,
 Markus Armbruster <armbru@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261211124026.1712681-1-berrange@redhat.com>
 <20261211124026.1712681-36-berrange@redhat.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261211124026.1712681-36-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: tIPcWRL2Id7_UJ0S1mvUA-xWWmAiTz6i
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c358b cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=20KFwNOVAAAA:8 a=ZqXBuNmqN5PYK1L8RycA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfXw3RTpvNTVqMO
 bJev1fbVp+0QQmc/9ieBFqtIQyO02H2XbcNt9ga/tcSSXS4fImYF9MDxxVdNLrSp4xDmHEZlETo
 nfnIWwQqTmCuQopV6BK9b8g+puP11g8Q0AMR+Tul3i/oHtMbK41iR5ixcCN7f/CCQrIdwP7+o8F
 KbM0A3OpZiAnHhq3A6VbZR6pyjECZ0eep5Zk6mh0XZHJ9KKNTCCCYUOdiCMTQptbw0wBPBpZlF/
 ojeuaBJihFxgbgAHxif0yFfC8zCzf7++WvkKZBiy9IEawYWhsBhiCNy3GvKvk8Vp6VLqv3NISKH
 KdaeOGgYQmKIzPEJUgZHah9ZgerVJTpBGIhS5cpZelmkYnEtdP8JlPJ7U1zil3qFg2Vd45Y/PG6
 FuxrDie/53IX6+v7KssbDVi4xTZWiUGLL/yIps4PLSaGvsw2Db7beUrEtFIN83dI2AGCG1Y2RnM
 AjoGOR1/AMR2I7H2L6Q==
X-Proofpoint-ORIG-GUID: tIPcWRL2Id7_UJ0S1mvUA-xWWmAiTz6i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfXyi9OVoqHPjhN
 GyspxR/ZjjVCdLB9gjocwiKTqyUGaMcUyoHQuJJ7AWYa7YlwY5u2V5Jb3eW/Kx1JCVtxq+DS8ZA
 sDMREK1a/rAzrd0GnzHJ/QJhjP2BP9Q=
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

On 12/11/2026 4:40 AM, Daniel P. Berrangé wrote:
> Add a QEMU_ARCH(...) macro that takes a list of arch names and turns
> them into a QEMU arch bit mask. The arch names correspond to the
> suffixes of the SYS_EMU_TARGET_xxx constants.
> 
> IOW,
> 
>     QEMU_ARCH(ARM, AARCH64)
> 
> is equivalent to
> 
>     QEMU_ARCH_BIT(SYS_EMU_TARGET_ARM) |
>     QEMU_ARCH_BIT(SYS_EMU_TARGET_AARCH64)
> 
> The macro supports selecting upto 8 arches, on the basis that
> the common usage will be either to create a bitmask of a small
> number of arches, or to use QEMU_ARCH_ALL for everything.
> 
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>  include/qemu/base-arch-defs.h | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
> 
> diff --git a/include/qemu/base-arch-defs.h b/include/qemu/base-arch-defs.h
> index f2e3bc54203..0756230ba66 100644
> --- a/include/qemu/base-arch-defs.h
> +++ b/include/qemu/base-arch-defs.h
> @@ -9,8 +9,28 @@
>  
>  #include "qapi/qapi-types-machine.h"
>  
> +/* Takes an integer value for SYS_EMU_TARGET_xxx constant */
>  #define QEMU_ARCH_BIT(target) (1ULL << (target))
>  
> +#define _QEMU_ARCH_1(a) QEMU_ARCH_BIT(SYS_EMU_TARGET_##a)
> +#define _QEMU_ARCH_2(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_1(__VA_ARGS__))
> +#define _QEMU_ARCH_3(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_2(__VA_ARGS__))
> +#define _QEMU_ARCH_4(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_3(__VA_ARGS__))
> +#define _QEMU_ARCH_5(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_4(__VA_ARGS__))
> +#define _QEMU_ARCH_6(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_5(__VA_ARGS__))
> +#define _QEMU_ARCH_7(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_6(__VA_ARGS__))
> +#define _QEMU_ARCH_8(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_7(__VA_ARGS__))
> +
> +#define _QEMU_ARCH_SELECT(_1, _2, _3, _4, _5, _6, _7, _8, NAME, ...) NAME
> +
> +/* Takes a list of SYS_EMU_TARGET_ suffixes */
> +#define QEMU_ARCH(...) \
> +    (_QEMU_ARCH_SELECT(__VA_ARGS__, \
> +                       _QEMU_ARCH_8, _QEMU_ARCH_7, \
> +                       _QEMU_ARCH_6, _QEMU_ARCH_5, \
> +                       _QEMU_ARCH_4, _QEMU_ARCH_3, \
> +                       _QEMU_ARCH_2, _QEMU_ARCH_1)(__VA_ARGS__))
> +
>  enum {
>      QEMU_ARCH_ALPHA =       QEMU_ARCH_BIT(SYS_EMU_TARGET_ALPHA),
>      QEMU_ARCH_ARM =         QEMU_ARCH_BIT(SYS_EMU_TARGET_ARM) |

The name QEMU_ARCH for the macro is confusing, as QEMU_ARCH(ARM)
represents only arm, while QEMU_ARCH_ARM represents arm+aarch64.

How about we solve two problems at once?

Let's change semantic of existing QEMU_ARCH_* in base-arch-defs.h to
cover only exact target, and not base architecture. There are not so
many places where this enum is used so the fix is pretty easy:
- hmp-commands*
- qemu-options.hx
- system/qdev-monitor.c

Then, we can drop the macro here, and simply can use:
.targets = QEMU_ARCH_ARM | QEMU_ARCH_AARCH64.

This way, we avoid one more complicated macro and make things clearer.
What do you think?

Regards,
Pierrick

