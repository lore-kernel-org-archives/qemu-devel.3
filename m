Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5446606A32C
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PLVL/yuR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BEUwh40V
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyme-0003Fz-33; Wed, 16 Dec 2026 18:51:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdymb-0003E3-TR
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:51:41 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdymZ-00032e-Vh
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:51:41 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6qAH4079953
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:51:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 mNtgYg2PNUt6FZvOq//PDYa4Ag/ndFmtVft8nTGM+Jk=; b=PLVL/yuRFQh9TjKq
 4RzNmr0mMzn+XJjw7eJSjGPL6gFAx2zFFlfxatiTYT9IJblvdF0ifw48VHae4VPq
 bxByeFQBRJ6ozosU/XQ4+X6cKFsM+rJR4F1Il3z3jkOy2+pfDF83nz5x/grfDkVC
 DBnvLnPvyNXGBhtiFnKSSRB/SH4EywjclV2sE4bmhUDiQF8Mw3PEhLwuVGOeZWBs
 o9BDyYNYWH+/yfZffih83IcI5lr5hMHzdCvBMzsg5VhjDIjGiMrrLJ0GR4bUWj5c
 5MDkJ/gqXj/xLLOOXt6j6jNjSXKPX7dZeqWy7o232rATxitp+WXUncJ11LxNG5O8
 X4U0zA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46kgxe-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:51:38 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-383ec96a7deso131560eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797465097; x=1798069897; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mNtgYg2PNUt6FZvOq//PDYa4Ag/ndFmtVft8nTGM+Jk=;
 b=BEUwh40VLyVXyWmDO4IVy7hE2uCvF7ZhE8QyIZomZVhUgsidkQn8DeXNvMYiJrbGGf
 nrWrqebTH64QGGEVoaXOz/QE2w3Adr3uTNpQf8HHSwxUW0ej7zhDUIdvoLkVIY4w4ZIo
 X8y8rFek3B+FRe71rWAYLOY75vcKskXLu4o817cc3xC1MVy0c71dTsdj33nsU/VcCtpS
 HwXIryy0tAHOV+D+JfDWJC6095bxwWtHBheu06UeX3EKTT0gDRu1FamnQBkRzwApKo0Y
 Prs8HvfNnY3uYFjh/bi0x25d5Yg3W4OUF1GT/C0ctwUk4jRhNqEOhrQQUszU8rNmsEB4
 qnYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797465097; x=1798069897;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mNtgYg2PNUt6FZvOq//PDYa4Ag/ndFmtVft8nTGM+Jk=;
 b=zx61b+6qFvRXYoxa0JFnDE2UpeRQLm5jCMWVUJfG1iQiJ2Z7wCrdzrWhh9Vjk5Lpoz
 7pnOKU61JruXgMv6jHq5v1j/faORMF2ZgV7X7mR7KxvS8EI3X6wF7UPAVGlzl1fzCh5t
 JXARsuIGFxLCkUABTQUJIQHADqXlPNUDGvK7kfc+t8uhKC8BkCnoy2O0G4xCfjzSEXn5
 2zgIXh9tDF6niyWdJIAHhqzoruWYQsQE1QbmTbt9SR5qnBV2+oj9tsDSyrD5eRQF6qLH
 YHGO1j7n0JsV51itcuLqWCfNLvwTJjdgNOXpt9mtesInNjZZ/5j0QhYsIFc6d/pwSxWO
 VXtg==
X-Forwarded-Encrypted: i=1;
 AL+hErHHW1lJl3MbU6d7duF4XGH2NvduPUAEEQOcbAqdi78BTlDuRNghcmmgkkcnZ9t7KZWkl0H0L4Re8Dk0@nongnu.org
X-Gm-Message-State: AB4q+uGe7VaGI03KlS4maZDAVibrWacR/3s43w8c/4bFoHOVlvKbwf3Z
 F6vxflCPLWIXS+ujb5TdzLMcaZZ11GYMNNZJc8+mZ/ZH7hVtJcenDqCHZB0NT9/FaXEBsNjaRG8
 Rw0WaYOE25SD8vgm+zJmKDWjBxR54ZYU2cc/zsQF1MqJ1n0T7mg3E3FQZFA==
X-Gm-Gg: AZFdTZdNUeL8hgML55AlKXrQvpX10+9h0lFo2QNtegXZqJrbiPG+uNrpEtvxW7M9M5z
 m47ARvVOt7lJlnxmQeJTP/h9Lbp1NDGEZLZAevv6ofZrYcNeIuS038Q7KOxvdMCDDEhwgFwTQ5w
 dMpFaw8db6tONpWF1In9aS+AQf42mm5g+3oQhPjrKFwYO3FQsn53WOYdTbbXOwmY77jqamxfs4M
 dBwLEu5S0sRzPOhw8HgJY+vpSuLeln+ZGBCRvsBDw9zndaZJCmTC/BqHThGWA9wcFiJ5S8vQ3Qj
 dpxDJRsamGNUlTckVXnoNy+4bGTBbXSZGfTzzuenoICqLmpzlKisZ35SbhJeg/iO2sPXpGFfSmG
 NALdPRmcHNtxCWeeNCK6XQISUkgPRkVO8OmslFqSyzNY6iyh+2Tll1m+nx3cVmiDjymC/HbAwdV
 7eZ/O4XQ0XOSG7cGAueHpYf4a54YZWGzuN+s4z7DPbJbbnty1SsGlMUA==
X-Received: by 2002:a05:7300:d13:b0:389:aca0:ed41 with SMTP id
 5a478bee46e88-38a54445c54mr5550848eec.27.1797465097180; 
 Wed, 16 Dec 2026 15:51:37 -0800 (PST)
X-Received: by 2002:a05:7300:d13:b0:389:aca0:ed41 with SMTP id
 5a478bee46e88-38a54445c54mr5550801eec.27.1797465096650; 
 Wed, 16 Dec 2026 15:51:36 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a60b81sm16980184eec.22.2026.12.16.15.51.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 15:51:36 -0800 (PST)
Message-ID: <44eeab5b-11d1-4ef2-8672-acdb60580351@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:51:35 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 06/20] target/ppc/cpu: Register "host" CPU core type
 dynamically at runtime
To: Utkarsh Verma <uverma@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>
Cc: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, Nicholas Piggin
 <npiggin@gmail.com>, BALATON Zoltan <balaton@eik.bme.hu>,
 Glenn Miles <milesg@linux.ibm.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Bernhard Beschow <shentey@gmail.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Aditya Gupta <adityag@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
 <20261216220106.1475167-7-uverma@linux.ibm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216220106.1475167-7-uverma@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b23240a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=t7fjr5RlQ5hCFQG6NsUA:9
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: l_O1uWTFZJHdX_Gp0fSFsy5URUKzBnKd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5NSBTYWx0ZWRfX1FG75qbScWo4
 JbXl+e0ow7yJ9fqVTh8VHSVuS7lD0/uBIJoHRcnqmHlcohDCfgiscuhgddyzyv3G+vy+QcYZHPN
 5lH4CwygzgY5vGX3MBVOoqCEKcbMCf8=
X-Proofpoint-ORIG-GUID: l_O1uWTFZJHdX_Gp0fSFsy5URUKzBnKd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5NSBTYWx0ZWRfX2ucrGl6/sd/y
 IagnjetbH+I7XJvSuYxdZS6lMkwTUcIhkRMvQLWDXFoEBG5QWF/AeEz4n2nkSVQgyFjDJJMcHAM
 3SbTeVtKc6H/eKNCDYGoYy+2dLCUE9oqaofs14NPlKDqmS8UQlSSanIRwhGeHgnsMWYMntkqpLt
 ifH4HIFiRMXU4IoTzHpUYD6EJE8MwnNv48ab6eUrrV6sJ9g3vsKhNOGMTyED4I6hTN88lxlAtKC
 90mJiKE9IXagAKX2HSl0ncrzu+17KxWVgbO1cdkJMXBy2+WbL4d+YyVYoHPHdZA+6FpMkDk73Df
 13Bo048cH+pl5fF23SDlgItcdSb3vyO4QbTO1xS6Lw5Hn6C7WsKqdB7x5n2whl+qqKD0htnRBo3
 UKogxyxo08RXmENRbEdQWcJonI8BiY54Zbxbx7Jy9OhBBBRA+JPuoDJvsZEYqqWo1I8rKCjwpag
 vL74Ppmtkg1cb/EmHeQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160095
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/2026 2:00 PM, Utkarsh Verma wrote:
> The "host" core type was statically registered under CONFIG_KVM.
> To remove the CONFIG_KVM ifdef, register it dynamically via new
> kvmppc_host_cpu_type_available() callback function in is_available field
> in CPU core TypeInfo.
> 
> AI-used-for: code
> Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
> ---
>  hw/ppc/spapr_cpu_core.c | 10 +++++++---
>  target/ppc/cpu_init.c   |  8 +++++---
>  target/ppc/kvm-stub.c   |  5 +++++
>  target/ppc/kvm.c        |  5 +++++
>  target/ppc/kvm_ppc.h    |  2 ++
>  5 files changed, 24 insertions(+), 6 deletions(-)
> 
> diff --git a/hw/ppc/spapr_cpu_core.c b/hw/ppc/spapr_cpu_core.c
> index 9a9351991c..31fa962528 100644
> --- a/hw/ppc/spapr_cpu_core.c
> +++ b/hw/ppc/spapr_cpu_core.c
> @@ -412,9 +412,13 @@ static const TypeInfo spapr_cpu_core_type_infos[] = {
>      DEFINE_SPAPR_CPU_CORE_TYPE("power9_v2.2"),
>      DEFINE_SPAPR_CPU_CORE_TYPE("power10_v2.0"),
>      DEFINE_SPAPR_CPU_CORE_TYPE("power11_v2.0"),
> -#ifdef CONFIG_KVM
> -    DEFINE_SPAPR_CPU_CORE_TYPE("host"),
> -#endif
> +    {
> +        .parent = TYPE_SPAPR_CPU_CORE,
> +        .class_data = POWERPC_CPU_TYPE_NAME("host"),
> +        .class_init = spapr_cpu_core_class_init,
> +        .name = SPAPR_CPU_CORE_TYPE_NAME("host"),
> +        .is_available = kvmppc_host_cpu_type_available,

Fine for now, but is_available is about to be removed:
https://lore.kernel.org/qemu-devel/20261216154249.1633998-1-berrange@redhat.com/
Rationale is to declare targets statically instead of a dynamic callback.

In this case, it doesn't fit, since CONFIG_KVM is a combination of host
+ target + configure (we might use --disable-kvm).

I pinged Daniel on patch deleting is_available.

The solution I see for now is extracting the QOM host type definition in
a separate file ("cpu-host.c") that is only added in build if CONFIG_KVM
is set. By doing this, we move things from C file to build system, where
we can consume KConfig values.

Regards,
Pierrick

