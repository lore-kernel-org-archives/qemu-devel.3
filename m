Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5759C606A330
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+23KDDo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EER3QPFE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ5Ew-0005Kl-UY; Thu, 03 Dec 2026 06:44:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZ5Em-0005Ix-3i
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:44:33 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZ5Ek-0006ZV-2S
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:44:31 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3AGQ3H3169972
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 11:44:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 S5bLM4iT0k1BjoRKzvFkvX4O1rKHChOhs1I8Ew4wEys=; b=S+23KDDoSuh5ZuvT
 KJqFrpDwDB7zQysUT5TD+U/PObAbqzySTi1jpKz4u3LBGm/zjZ8Znpz59BQ6COpG
 ukPBuNLKoKkr/V6cU09LKF8XG62YfXybOEbUKpChaC6X6YcRTvHe8HhTM3UAwAuW
 okpvp7xquu3K8zXmn0KZ/uQVaxxdmto+FeJAo2UteF+ZhNc1ZM/i+oeMZ66nSr9Y
 rnf7cGB9jf8VMjYIGK8N+oqRPRGDr5JA0CFmlRolse3+TQ1hjVnECiq9rSbXuabe
 z9ITxbJ4sT2WSWP9UNn+wTKl/f9q9Upbp6ykkXMBi+++oLjUbOBSeQg9ibkIXhU1
 DO0JZQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypcy1d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 11:44:25 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f1426c0ee8so63805075ad.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796298264; x=1796903064; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=S5bLM4iT0k1BjoRKzvFkvX4O1rKHChOhs1I8Ew4wEys=;
 b=EER3QPFEyJfQDx56mr9yZkG7ZP7GrPBHii9LijZs4xGvmvBiEtzYkb/UL89qYeS3Kw
 3K7Zdo1YGd1TT6GVQj+aQMRmLWLSyodLPqyN44+fygc7pfHEnFkbLIavw9uSQsL9o47f
 rlGs85D+XPhCf7Sc15Zbo+x+ITs23INvVW5hpKbqPEeP1VqHDiMNdTfnUoYcXw65qnPX
 ++s+ZoPz6FxhRY3up3e47a9dFLyLHCqTs57Kl+TfT2rO0Kt/3mr8hQKV9a/UXFejS+oC
 K1UhEiavM3HKrSodkX6xcpNpnO+WmcBI7BhY94bU+Gr+d8vyGECbZ4G27VAcxnpbabGK
 pY8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796298264; x=1796903064;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S5bLM4iT0k1BjoRKzvFkvX4O1rKHChOhs1I8Ew4wEys=;
 b=gW3AvxWqipE/F/H6s52bS/xotXscuLi/utAqg/E8UeZQ0+O7eT0tViaPAuiRFrccQ7
 ewT31iEbN887uRsBjx2Y5mWVAWFb32kEVg8qRRbOqrv5LfLr3Dn5gQ2b9OAQ3QpORBpq
 9HnScuikIrW2mxisubtCAWq8SmgunbJLcMkuGujjuAnPwt251IiKd1xc2O/5hkTtVuK8
 /4duoFDx/L3HXMULs5fHidGuagkQzDqWeUyWQwElPYA3bgm+Za/AEuDPrsWaP+1M9TRo
 ZiLRNDxP4Vs2nHkEZm0P4mL/qVlkxevvNUEY53xyWDElrSh4ucAzUCQFOZsZpuw7M5YS
 Vw4g==
X-Forwarded-Encrypted: i=1;
 AL+hErEmqgmrJNu9N7J9dwYvGrWODq6diNIf8SH9FKTNMWyXphuywJb+C5QNwKOlgUTP1SU7xCz2+4fpYFN3@nongnu.org
X-Gm-Message-State: APuU4Z8El1KWX55uV+HyZTQgXV0NdxFiKsDZp3JkDUU2H6tzChZK0zHO
 CHZnn3idC/L6xDhD+VFDQ+T8iR9KJi0l4ws2+6W7VVCSZIpMcWJKROjSS8W/Lr2S4CUVCzdj3c7
 szuhS2ZsKNf3omlheRqP0JAQEgmPbRCcs3Wc8Lw0VjwqRmb6aIEZZFKOrCA==
X-Gm-Gg: AZFdTZfp556uevAEHTvwH/lks3By5MUB6MM1cF7xVOXGNy4EC+zxlZHsgcZaicxZm/t
 9xZrLXws1l/kjQopdljmBvq3HcXVzqtrmS+R2fnvempRzENxfzT5+lujv6tSH8q90o4tWYODgKf
 V7zyMhMvRo+XFRzzNpWRxqvog4Zwy4gf2AM4tbqGI7kysXvETEqtQScKdhsO/nZAw513zvfzSvX
 hp8wbpxqQt44jO7lz6/WXE0qFPXCwyE+CJvkCYMfsvvkqxEEbA2nhVcdMUmT3zQkZ3A8XoS0msP
 DXCABAapixnp6Ik2H2kPcIkY56mpnFZi2eLMeMrMW/k3lcKlF21VwDmo8qU45yp9tu5HyDaZzXw
 ziD00fMX+W+QjxpfC2jy/CwGZVFNg/YJLu0b7k3lhPAf/iBYe3LutBlnwgm5qmpaVEL+jZDOTCm
 29f/rJmWI=
X-Received: by 2002:a17:903:b4b:b0:2df:991b:4368 with SMTP id
 d9443c01a7336-2f03f1817ddmr487769415ad.53.1796298263686; 
 Thu, 03 Dec 2026 03:44:23 -0800 (PST)
X-Received: by 2002:a17:903:b4b:b0:2df:991b:4368 with SMTP id
 d9443c01a7336-2f03f1817ddmr487769075ad.53.1796298263189; 
 Thu, 03 Dec 2026 03:44:23 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c1f42sm218804485ad.25.2026.12.03.03.44.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 03:44:22 -0800 (PST)
Message-ID: <6c82fdf9-d2f1-476c-9f9a-9bbb6df37d9a@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 08:44:17 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: add SiFive S7-AD CPU profile
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 "Fea.Wang" <fea.wang@sifive.com>, qemu-riscv@nongnu.org,
 Gary Zancanelli <quic_gzancane@quicinc.com>, Jay Chang
 <jay.chang@sifive.com>, Gary Zancanelli <gzancane@qti.qualcomm.com>,
 Frank Chang <frank.chang@sifive.com>, Jim Shu <jim.shu@sifive.com>,
 brian.cain@oss.qualcomm.com, Mark Burton <mburton@qti.qualcomm.com>,
 Max Chou <max.chou@sifive.com>
References: <20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX0HOi+evPeah6
 oQa6mxcbLpME7DX+GHKiGy7eDPO3t2Dgg8jVG9JCfD4WpFTf8qG+TQKQ2Rw0KbQI56T4VVQIMyz
 XAfTo3cgXDHY3LbkL1Kqdmdg6mc+PjY=
X-Proofpoint-GUID: Omdaq8aKcM_wlPhCN4fb3I-eMILssiMT
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b115619 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pFyQfRViAAAA:8 a=COk6AnOGAAAA:8 a=JF9118EUAAAA:8 a=EUspDBNiAAAA:8
 a=BqJZJqZYYrQzY3mq5tYA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=oJz5jJLG1JtSoe7EL652:22 a=TjNXssC_j7lpFel5tvFf:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-ORIG-GUID: Omdaq8aKcM_wlPhCN4fb3I-eMILssiMT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX7dc02QqSxK9O
 oGPWt1MOrNDhE+CHx3Ie8Whm6HV/dW2573AYKB9L54mTu/BUeWZOHnPMGmSMhmyyFaO+fsGrHpC
 Q2qj0T9eY9G9AXXm7qMJR/ir2JjeHeD6hYC5JxYjrll2E95XNMePqRGEpBlUMwzlU4FBS0dS+V9
 OJoQXYtr7+YXnK2yQWxByzzZF2+jC6XXg+t39RwZTrZzjkRfRdqRmY+u0mL5941qyGYBBXiRzIK
 xPg12ygQ31jZmNr57pZtcQ8A9yGm0hGejoQQHOOEscO/5ZDm16EJlFvFIRcnpOK/Q0bjl3rdxdG
 dM6xcLjlrnh3PEwvlR1yWFjpEPc0Oo2RJwQ74oB+rUOPHYKkK7B/cb8R3tksNe1LftL3eBpaPGI
 wTJnDCiKzd7onSrf/BjcEl07wsrWmTIS7UIx7mo5LGVSXeEuhf+QjBrtvvRkty+SyX4CQ43ZjHk
 UPsloT+t/WQlBlvJ/zg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030046
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/2026 6:33 PM, Pierrick Bouvier wrote:
> From: Gary Zancanelli <quic_gzancane@quicinc.com>
> 
> See https://www.sifive.com/cores/automotive-s7-ad for more details.
> 
> We are using this cpu internally at Qualcomm. After a conversation with
> SiFive folks, we publish this in case it might interest upstream.
> 
> Acked-by: Alistair Francis <alistair.francis@wdc.com>
> Signed-off-by: Gary Zancanelli <quic_gzancane@quicinc.com>
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/cpu-qom.h |  1 +
>   target/riscv/cpu.c     | 24 ++++++++++++++++++++++++
>   2 files changed, 25 insertions(+)
> 
> diff --git a/target/riscv/cpu-qom.h b/target/riscv/cpu-qom.h
> index 61234842e3c..0aa38544094 100644
> --- a/target/riscv/cpu-qom.h
> +++ b/target/riscv/cpu-qom.h
> @@ -49,6 +49,7 @@
>   #define TYPE_RISCV_CPU_SIFIVE_E31       RISCV_CPU_TYPE_NAME("sifive-e31")
>   #define TYPE_RISCV_CPU_SIFIVE_E34       RISCV_CPU_TYPE_NAME("sifive-e34")
>   #define TYPE_RISCV_CPU_SIFIVE_E51       RISCV_CPU_TYPE_NAME("sifive-e51")
> +#define TYPE_RISCV_CPU_SIFIVE_S7_AD     RISCV_CPU_TYPE_NAME("sifive-s7-ad")
>   #define TYPE_RISCV_CPU_SIFIVE_U         RISCV_CPU_TYPE_NAME("sifive-u")
>   #define TYPE_RISCV_CPU_SIFIVE_U34       RISCV_CPU_TYPE_NAME("sifive-u34")
>   #define TYPE_RISCV_CPU_SIFIVE_U54       RISCV_CPU_TYPE_NAME("sifive-u54")
> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> index 15c27f4ce46..87b15692326 100644
> --- a/target/riscv/cpu.c
> +++ b/target/riscv/cpu.c
> @@ -3608,6 +3608,30 @@ static const TypeInfo riscv_cpu_type_infos[] = {
>           .misa_mxl_max = MXL_RV64
>       ),
>   
> +    DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_S7_AD, TYPE_RISCV_VENDOR_CPU,
> +        .misa_mxl_max = MXL_RV64,
> +        .misa_ext = RVI | RVM | RVA | RVC | RVS | RVU,
> +        .priv_spec = PRIV_VERSION_1_12_0,
> +
> +        .cfg.mmu = true,
> +        .cfg.ext_zifencei = true,
> +        .cfg.ext_zicsr = true,
> +        .cfg.pmp = true,
> +        .cfg.pmp_regions = 8,
> +        .cfg.ext_zihintpause = true,
> +        .cfg.ext_zba = true,
> +        .cfg.ext_zbb = true,
> +        .cfg.ext_zkt = true,
> +        .cfg.ext_sscofpmf = true,
> +        .cfg.ext_svadu = false,
> +        .cfg.pmu_mask = MAKE_64BIT_MASK(3, 29),
> +        .cfg.max_satp_mode = VM_1_10_MBARE,
> +
> +        .cfg.mvendorid = 0x489,
> +        .cfg.marchid = UINT64_C(0x8000000000000d07),
> +        .cfg.mimpid = UINT64_C(0x0a231123),
> +    ),
> +
>       DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_U54, TYPE_RISCV_CPU_SIFIVE_U,
>           .misa_mxl_max = MXL_RV64,
>       ),


