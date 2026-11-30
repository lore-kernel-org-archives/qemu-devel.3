Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D126D606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UV4zDSqH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DDF7PSL1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY86t-00036v-1B; Mon, 30 Nov 2026 15:36:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY868-0002eN-Ii
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:35:41 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY865-0005lp-IV
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:35:40 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQDaw2032738
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 20:35:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xk+Ud5+OrnqfO6F8XRYi4vYGJO+CuV0UuArV4UAgR7Q=; b=UV4zDSqH9v8Nn7Fi
 ezs7aE0IZhH3dIFXnedUd/YUlXFpWhwag0HoKQWggJO6fM2q9I6IfVCiVgSAzXMP
 Z8GhJ8KDB2c0oO66T+wlsQuXq8lWy5mmJ3uy1F84X/OZEjm929gcYUQc/jc0zuJ7
 qladNTQheeD+i7t4kKTvQiVz59e4q7Xxs/KEkQFoXrXM6Q5ibZHLNsugDDOBQdfc
 fqWIBsc8grgJPn5qeoBKi9sI2ER9iEz7rzKuZrl7wgQtwZYt3+G12TCyr8VUitq3
 jOUYZ66/nEdwtg8yuOmcGa6yrgKKILf8niXWUscEiQxcOlM6HNAF+sxQUPZApDB9
 qF8LsQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0d0v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 20:35:36 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-386a65fca25so10495180eec.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 12:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796070935; x=1796675735; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xk+Ud5+OrnqfO6F8XRYi4vYGJO+CuV0UuArV4UAgR7Q=;
 b=DDF7PSL1touinERMdIIiLZvZCpCLMlSdJ8dKeK3MDxwAc/tDe1MYPuoSqiVykD1AVA
 iXZLV+RRnEAH6Ry/KnyRfl5qvfuRxtztEUNqGg0s7GqvQTZPJ1TRwhVnFcj6NqPOCVkU
 Jqlk29v5G5ly9+1PU/c1CfSytGPDH1hrkgGW9C/E6vyDdBMaJeFFIQgy44L2U1pM5sgL
 akQhvfFGzQLWb8Hdz0zmEkZfnoSeMwN9GQJi16O3GA833Lb2jbQWnzJmuSpoXh7F/6WR
 mqEhK+7Dt8RZQOs0kfn8vuWPTEhlzpYbuoiS7m81gfmnmWGSeSlA8qLdim/9uCkGZyW9
 TCaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796070935; x=1796675735;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xk+Ud5+OrnqfO6F8XRYi4vYGJO+CuV0UuArV4UAgR7Q=;
 b=P4Russ6omERlRn46TYl5H2zctfhH9eHISBu6vtMZUuCYU+nvgEMyyhKSbn8kqah8Nx
 AXlz42XwZk8YfUchxkwLNxYSpyaehZmMx0UIMWje9fKmZOg/PBDKUy19WqX8YS8szVWA
 rBxgQT/g4YREd+kOzPYecl389heAY8l4ulVo6H+QuQv5n8f/YFCuOHTbFF1tXo0NJY4a
 2Ssxs+iDTxh3XXt1tgNfZO9jETsg6vhFFSUjF71YZcYnB6x5YZvfxXYQeIgVNXi41sLe
 TC3m5EujEEJS7kkAlYcL7r6euxx3KDuaiNyZy4Mi5Y94HV+XRgEmiSjRFcxnkHdEqSz3
 mYWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFH2eoYgj4UQoo5J9UIsNEhKstjOeaHkeGv4nUYYVSu+5xIuJint4Lqq+2QguJ6oer0UejeuhksWrII@nongnu.org
X-Gm-Message-State: APuU4Z/6edaBHB6ulbNBvn8bYeegkQLGuW3uD1pBVeXSvVe0WF91bng0
 3ODwzrEsklnxuH+RqB8nPsXxNMLg4tKNwSwjpM4lI8gqs2A7dtMijf1bjtH2bcIbS3OnIZxurz8
 tFuow7HzMLKAh8YTkWUxwZq1zq0l/4aX6giOMyB9y9OsjhfNP1mNmDVDVEg==
X-Gm-Gg: AZFdTZeek8xLTt03tWjy6PL0XoOWaomEl2FQvZbMJChaMjYvlbukqt0FMAFt4LEP7DH
 DsF4o8tEDkiHx6JkFtm9E0YMX6dZgHRjM/DZ9Vdh09Whpkk+N+tCD3fDm2t+C2DyKhhAtzKt8of
 4KcAGEx8uDWPpVNvmBVHMZyCkp8SqxE8mciYhfVc0fcsZ38vqFrk2H8rgrpTIzbHWyG+oLY5aYn
 NJ8tO0AYPfTKpI2BwUIzmTevibO71ZcipdlV1uPkCjKXWSycVG7gBXijcLTCkltvr0zouJw4yJi
 zGzv+XvVuxdFf4ONUznDTPtrBfs0kgigQdy2BljRks9ROJp7sz0kdTpQHA/PnbJ1szSRBr18Xb0
 vSREdRn88ix4X8kS6lwrbPf/KNXMMpBkz8IfR+iIYVwYoe8RaqmIHAtsEUhoDejB/MepNIZw9QQ
 6gxzROTLiGFJe5+ayFfCuk4r+6LVw+Z3L3PaNcdWuGpwM=
X-Received: by 2002:a05:7301:714:b0:379:730d:db52 with SMTP id
 5a478bee46e88-3857045098amr32096866eec.32.1796070935365; 
 Mon, 30 Nov 2026 12:35:35 -0800 (PST)
X-Received: by 2002:a05:7301:714:b0:379:730d:db52 with SMTP id
 5a478bee46e88-3857045098amr32096843eec.32.1796070934884; 
 Mon, 30 Nov 2026 12:35:34 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd46c5sm128368387eec.11.2026.11.30.12.35.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 12:35:34 -0800 (PST)
Message-ID: <ebc418ee-ce35-4e58-b3ef-91c1cd328876@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:35:32 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] fpu/softfloat: gate hardfloat on working fmaf
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Yoshinori Sato <yoshinori.sato@nifty.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-s390x@nongnu.org,
 Aleksandar Rikalo <arikalo@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 Laurent Vivier <laurent@vivier.eu>, Song Gao <17746591750@163.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-riscv@nongnu.org,
 qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-ppc@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Helge Deller <deller@gmx.de>, Weiwei Li <liwei1518@gmail.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Aurelien Jarno <aurelien@aurel32.net>, Chao Liu
 <chao.liu@processmission.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Stafford Horne <shorne@gmail.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bibo Mao <maobibo@loongson.cn>
References: <20261130201623.159433-1-alex.bennee@linaro.org>
 <20261130201623.159433-5-alex.bennee@linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130201623.159433-5-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0dde18 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=p0WdMEafAAAA:8 a=FP58Ms26AAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=N4OGZTMSDflNM5m9YrsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: 2g5jgCkEROmYRPRCLjkEwQRSBSNoTUdD
X-Proofpoint-GUID: 2g5jgCkEROmYRPRCLjkEwQRSBSNoTUdD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MiBTYWx0ZWRfXwy8XhtEhU8XA
 /dtxzd1ln+pPj3glCRfNZsmNQtqLiM9KGzEJmdFEEeKSCL53cFN/SIKLLnKWBSjG1HimirlpS4g
 CMdhz71OCvk9TrMDMOGcH3v9RWNWlRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MiBTYWx0ZWRfX/aEQgl0UsJqT
 uH/9KXb5ZgrN32nY680toV3DbJGCoHWniwbhuncMHV7kE0ona4dJBbFEngqE4L1u/olBA5DBCcU
 XE3Mvo28ehdAJGq8vDSInEEgJvG16m6t1rTxg3OlT9ncREnyCUfYOtRCMI0JQgcfQQq2Yy44JzV
 efsgNyJsmSa/iiSyl0THxCfbpgRlp3v6nKPPQNsh0JeRPRlS3S/eqSLDnXA7YPaSiWgiMT3+01s
 zPL9Z318/mblly9YVdFkftpo+xh/dZTriC6XCDnwRhYzj/f7FRQUIi6Z7/iysRttgh9IeIJyXZd
 TIcaNkUkg8N/YU2oBGPqtTSoIsX7shCflKQgRz//+TFqPp0/7nANUX8R9JnySpG4OzpyfqSbDRr
 lX8CoQ2AcDGgxuOcYJ4F28VuJYNLaYHR9MlZBLeMUx4Q1ZBMINIgwg+FC57XiBBWZxy/+8NZ76S
 smNOrlkrLF1k1rZGTPQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300082
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/2026 12:16 PM, Alex Bennée wrote:
> We already had a test against fma to catch broken glibc's but
> apparently there are mingw64 cases that are broken for fmaf on
> Windows. Add a test to softfloat_init so we can disable if we detect
> the brokenness.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5023
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---
>  fpu/softfloat.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/fpu/softfloat.c b/fpu/softfloat.c
> index bc244a44ffb..4531de5e6cf 100644
> --- a/fpu/softfloat.c
> +++ b/fpu/softfloat.c
> @@ -5161,4 +5161,14 @@ static void __attribute__((constructor)) softfloat_init(void)
>      if (ur.s != 0x0020000000000001ULL) {
>          force_soft_fma = true;
>      }
> +
> +    /*
> +     * Test that the host's fmaf is not obviously broken. For example,
> +     * mingw-w64 can perform an incorrect fmaf on certain hosts; see
> +     *   https://gitlab.com/qemu-project/qemu/-/issues/5023
> +     *   https://sourceforge.net/p/mingw-w64/bugs/848/
> +     */
> +    if (fmaf(FLT_MAX, 2.0f, -FLT_MAX) != FLT_MAX) {
> +        force_soft_fma = true;
> +    }
>  }

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>


