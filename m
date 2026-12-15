Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E159606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=famBPFID;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XHzNi1aH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdauq-0001Bs-8x; Tue, 15 Dec 2026 17:22:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdatX-0008Lk-Bb
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:21:16 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdatU-0007gO-Nx
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:21:15 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGQfJ3683890
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:21:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 GQvZgyoXe4BUYO62ZKuY6OZWfuL0y91L/M+XD9k3Cuk=; b=famBPFIDTOKpW9dH
 fR73NOeZepY04tsIVWyL6+E3xRhDefuendWpqJSgKHhOdFj95H1FYcm7UaGRsyQW
 F8MheXxRTyKlUK28iVsa8195Dkbt59WMZU3jMH97gw3tZZA50hAHqyIEHZOi951K
 FCz1Yoh0g4QunmbDLB+k6RY6XbXJix8QlG7yCNM7IVEAVXtQMoRhK+ESdLWEmria
 s9eZY8O8cN//1UfwI/5U4v2mgGdHdVd/uGNzbVfXsHITS5Yb4yRqHdtJ2CwU6h3k
 UB//s/NZ7sb8n1KvTVyTFO1l9gelMDjqSgLzxRY/Ro8r37Q5psjJKOwEiVKUslFz
 U9tEiA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp58jg1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:21:10 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b4b76a2b95so1768972a91.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 14:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797373270; x=1797978070; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GQvZgyoXe4BUYO62ZKuY6OZWfuL0y91L/M+XD9k3Cuk=;
 b=XHzNi1aH7R+5h8indF9SxjRzqcIlEp0sOfBfWZno5ohvkR3ZZPG2ef6Y43KGvN0/3v
 nZ2upBwMDidhAELMMKcfJVrMGppZ4CNGgf/nFHemjDma26eKamDncApJNk5LfX4KDInw
 +Y5CRO6g/75hCE0pYEQtrWDh1as02SjjJHC4MPtEWY6yBe0JiKhr4vQJekso3+G2jMVg
 8PEukh6D0tcETttYsOBUVgXNjr2EXwUkIAFyW4jdGKlV1RBy+8b7f4YGBTIjTs8Gus1z
 Qm8enJtWr2C6ycTsF4iUoH0MZrRy4vvTSvjktj8iq21yTAj/bbp3M/E644AQQbOdM4vJ
 zcmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797373270; x=1797978070;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GQvZgyoXe4BUYO62ZKuY6OZWfuL0y91L/M+XD9k3Cuk=;
 b=EyRYh/9PMU/Ao8gQcjfJhrC/wceMRCnb/D/N8NwQHsVDP2h0h0hnQhWHAbbJTUAug9
 2doqaxDMEeVFInkLORGD55BoUK6hHeatIkNl1biMnq/azjHjmHl5offhwgH92SMHoArw
 3+MOYp2egdOEfJmpcGzW1vAKRRRLr4JBNpnSDWJN/77Bkj7Cvh77s5Xta93AGjxgYHBu
 EQxsIAGihkC6nanGK+6TV7M6Sfugtzb7zC5Tbx8AQmDWt0PIeo1TbVIOvC8/SUk4UZi3
 VIqW5t5IgLZZdEiVSsk4p9JZNIdKkUrUt9isvxBxUY3gd+JtulqT+w5hYVQwzPwKpDk7
 XYNQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGS+Duh3+CZ0sLHTPzs/45Ai5Bxu70z4WVzPWaA2LZnT4Kr9Elbz7k4SG+/J+DayF6fiZHtALoZ0FJJ@nongnu.org
X-Gm-Message-State: AB4q+uGur4RZuchunApymjwh91K8je81jpVMW7/yRn3Omx/lLhGNwSPU
 61SsQ6YKSppOpqKRTu2vzpBMWtzoTo+TLCGbZ4QL0OeJmtooL3PNMkK6zWmcMfkva62pyQIFPek
 gXZUw1ulUfmaOxnFsRvEYPPOXQI2D01UcFF7URjHnWpMuMip8eoarh00oOA==
X-Gm-Gg: AZFdTZeO48FhoQJROfEzs+T0/M1aeoHwe1hAJLiBQxoUgMTxeQgnzMApn/ATa4Uv9T0
 BUju2eNSbRl2YjR/pO79NK0+QpRGKBjXyh3JBnHNy59XImX1IA9n6GW2QsLHAHl+nFt0cgcfkY1
 YWtffcfROqzbS/V7GLH3DKEpb5qIb3MlILlSg45orOlJdShP9Jculei9fUZHwS2oZBAARJDsaW/
 fhssfgFOwfs3Ff6Z1BuGIox19tLKe3ZveLcGP2FZyT72CwvTdQeCJfkDsGYV8mvK4w1QsxqXs7Y
 Sct26SkMwQ3XuZKT0FNFJKLiPX2V0pNUnuDb5cG72ACHXZ09GoLPfNQSeY9HzQZnRA2aFx4ZsPr
 eQJ4ucSUd4v2ouofo+2dHhBPJHlbGk8iKOJygkX/9DZooOIiOQkWkLyBgIOYKt95X45OKInVmi9
 ZhUZwje3JRDXUSjLpXTTPfT8l/l9E5tG3tx1j8d8c2bCM=
X-Received: by 2002:a17:90b:1844:b0:3b4:127a:2bc2 with SMTP id
 98e67ed59e1d1-3b94602e64cmr679164a91.14.1797373269519; 
 Tue, 15 Dec 2026 14:21:09 -0800 (PST)
X-Received: by 2002:a17:90b:1844:b0:3b4:127a:2bc2 with SMTP id
 98e67ed59e1d1-3b94602e64cmr679107a91.14.1797373268984; 
 Tue, 15 Dec 2026 14:21:08 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934b9a35csm5672908a91.0.2026.12.15.14.21.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 14:21:08 -0800 (PST)
Message-ID: <2a3e9ffe-87b5-4494-b0e8-e3cf7073741a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:21:08 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] tests/tcg/plugins: fix dangling key and free records
 in insn plugin
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Alexandre Iooss <erdnaxe@crans.org>
References: <20261215070818.2156413-1-liguangshuo@mail.sdu.edu.cn>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261215070818.2156413-1-liguangshuo@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4OSBTYWx0ZWRfX+I/Be94H1Qjd
 XDDVtyWHVlu4Je0WDbzhmQ1ckKyMIJOKc/S8kDsWd6bxJpSrCrZIBQRK/QSX8FgCFyE7XLGLBsZ
 LwVYZOp9CyO6uIUKp+fpkXpSk1g3aYo=
X-Proofpoint-GUID: HyPUo-8TlA1_k3AqREh3vlkZ4T7db1cm
X-Proofpoint-ORIG-GUID: HyPUo-8TlA1_k3AqREh3vlkZ4T7db1cm
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21bd56 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=hPQ-YMyZT1DceSQ6y2UA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4OSBTYWx0ZWRfX/IQ8Wb1Sp2gi
 b0wgx8PTqxUnkWTFmohy/jNnAFSWIcEenqJmoS5zudXGFGQLpiXWQP1aRp2IGZ7LM3QoCQu06uy
 sDYLxT1259xAHEgU1KpQeRrP8bgbrpWtLJjhZzG6aZL+aQ6mVeWyTBemLDdLYwdsPiLW8ETGlWJ
 aFq1Fw9nQQyNSA+ueZxriyOzX4dycslH7K2m/WQDkrhjJQaQBIJZoOpwmQQfCwuTqX6x2XMeC+u
 KJuxFO3QkbR1IM+SNRBq9H3ke/R/R+VFuapUrAZiMfm7gW/N323Jb8bLppnua/dS54aY8zY67SQ
 Kd0PXaVxZGXkjETJgjBci6HtMtODYMo3H52CBhi2ThYPFEICpI1RQCWMDwT9R6ndkuntTo6fZhF
 NBa/XP3EDXjP4IoISplIan75gKcykJoMTsA2LMIrGBjN/VmmN+2rx0d032sIkd5Ll1mrNE50XkH
 4eXf5/ICKHPItUooRGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150089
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

On 12/14/2026 11:08 PM, Guangshuo Li wrote:
> In get_insn_record(), 'str_hash' is declared with g_autofree and passed
> directly as the key to g_hash_table_insert(match_insn_records, ...),
> where 'match_insn_records' stores the raw key pointer without copying
> it. When get_insn_record() returns, g_autofree frees 'str_hash', leaving
> a dangling key pointer in 'match_insn_records' for subsequent lookups.
> 
> Steal 'str_hash' via g_steal_pointer() when inserting a new record, and
> initialize 'match_insn_records' with key and value destroy callbacks so
> both keys and Instruction records are freed in plugin_exit().
> 
> Fixes: ee3878bda105 ("test/plugins: preserve the instruction record over translations")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
> v3:
> - Drop plugin_flush callback so saved instruction records are preserved
>   across TB cache flushes (Pierrick); dropped Alex's Acked-by due to
>   code change.
> v2:
> - Free keys and Instruction records in match_insn_records on TB flush
>   (via qemu_plugin_register_flush_cb) and in plugin_exit() (Pierrick).
> 
>  tests/tcg/plugins/insn.c | 17 ++++++++++++-----
>  1 file changed, 12 insertions(+), 5 deletions(-)
> 

Thanks Guangshuo!

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Regards,
Pierrick

