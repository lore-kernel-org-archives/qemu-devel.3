Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B8CF606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N539OOSK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CIDmkWXu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc7gt-0002es-Cf; Fri, 11 Dec 2026 15:58:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc7go-0002bG-6s
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 15:58:02 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc7gm-0006HM-Gn
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 15:58:01 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBKuckD3094226
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 20:57:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Tfjv7/uIpIh+q6c3PVDTpKMe57YyRfH/pyr2XT+kOxs=; b=N539OOSKAGQDWUKm
 vKBZtM9NhOYgI1CxxAxZTfeH+SCvlB98XEz1K5GznV0PAuGXXdoFbeeNhTJ0Z+UL
 aYCKHbEycKNdIiXXFOydN02yfRF2knTIPJj2sxudG7Lg06/Vy8g0Bg2PDB3ga345
 SHUpJOAN86gkqQvxOZCdMWVakfZH/mVxXZLEx6Vk/FHNjO3uKZ0RZPl2jv64rn1U
 7cry5QXLy8RjV4oxGxw5Jp3D+4NTDDMwJEYMwfHSpTHh3Ak+ZNIBCCG2kyHyVLOZ
 NUj9r8l4gXS94ZOI+aCaY7Znxk90fcaMbYUaGCWVMScGRHnVuQv2z6Yix66PjgHx
 crOokA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgrngr04t-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 20:57:58 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55d2c5f10ddso27184991cf.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 12:57:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797022678; x=1797627478; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Tfjv7/uIpIh+q6c3PVDTpKMe57YyRfH/pyr2XT+kOxs=;
 b=CIDmkWXuqv2ApaSGhJYPD3oIEQSZmx4nAruXmqUk4WE3/58xTCkNJtjZMxnYmMk/m+
 jDRtpunKiEIVB81oCQ5pU8a7lETdEdxr87lHoNn2q4cdkayAspl5kSYg0KG68CT1I4v/
 PvXeJdQqpgDUoim1OOsmF/5XWYEtT7ZiC28lyVKKJaXEfGzbpgLQbQsOExqdk211GEZH
 vLchY5XAE6VqKvd1DOLxspnZhCR1LuoqEZ+rB6DBUanV4fK3we8aBTt5ehh2Cm2spy1q
 SFcJomSq1bmQ7s7fayYSeUT7UawS0GOIuOX0StqbKnIinTHbglxA7uUPhqZ6h6JhfYAm
 c7Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797022678; x=1797627478;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Tfjv7/uIpIh+q6c3PVDTpKMe57YyRfH/pyr2XT+kOxs=;
 b=AOUADPPrKx0/b5Y+geyFT5NCBEzMYs3+vkgR9nhvLX3UC+RVI/ODKpYsagt8usUnYX
 EWistsDJ4t/Z8yACuXMN6a7WO1UZx29wxge3iwWrmgEQb/ERF6Olp0+cMobFQu0TuIBx
 TY8UY2wYaZa1ysnQZkhToqPDaTPzOoQuiBKf8kc+BXnPkW5VesWjANiF6NavQTZHmS5k
 a/5pNz+CMLbPHufCJis/SuLoz0q4NEGsK6gKOgT1TbeWDHk1Zj5UJyzPtH6u7+TIn1Rg
 NxqpjDV2lks+7/AzeS+XN/FhFmxvRKOgn2jnATThZamiV3pr/rq6PswIPo6l05LmbKoQ
 Sj2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFSZta3yTvphypJLqmmdJtAleY64MqYe7ESnsDmDg6ypUOIl2TIk51K45RnGOQrP+xpdQgSm7Pa2MoQ@nongnu.org
X-Gm-Message-State: APuU4Z/daA+JkwzOtwb47KiTRtjRlHLCcB+zBdKmij8udD7GrZGi/1DL
 ODwA5buVKNiJykQAA5L1DfkkEPdadv9kKcKIVR0Tz/6gqlV9A29Kba+BQW6uTy5neoxo/QxwcaV
 Sot5uAnigtW3bt0adgptN1+q+VpWdjc5Kut3w6vn9ClTA6y2YpJ6S8nrwAQ==
X-Gm-Gg: AZFdTZfNCA12V5tNfleVLT7O5YWz+yVP5hNxo/AKdWvvBOJ1XgTAExMNodmXflattTJ
 lUXPqt65DDMvAmcPeQ1uGEAfAQp9OFI/oCFUOzj4oZT3UPUwEU40Kw2i2dJkGWRA+Go/Ni0R09/
 lcglr4l4uHIvv+jn6erTYAW1uZv4kj0pDYhrt58S/Eh/k8lqNPL898XM8QOUyPMDcF8zmkyG0cd
 6rXrVsDrl1RUGHMRJ3IlinCWE6cTxSqmEv0W5U7F37OoBcMxVgKAlK1ZVDt1FAdrzMcpJ4Ge0Gl
 nzXephUZMVSDT2brfUUIM6BJOUDLzoeVefpJ7uSYAXWuUKowGYMl1VJKd9scKJw6L2K6qOiVA/R
 AxPJeUnjEGDOSZe0VsaiKFy4BzwPtFVaOHPWUcI43H+CtRHlR/+fJkN4FU3Ql94vKMPpjRSKsRl
 GpVa1WS32Elw==
X-Received: by 2002:ac8:59cf:0:b0:55c:fa5a:b230 with SMTP id
 d75a77b69052e-55e99106468mr76552111cf.32.1797022677907; 
 Fri, 11 Dec 2026 12:57:57 -0800 (PST)
X-Received: by 2002:ac8:59cf:0:b0:55c:fa5a:b230 with SMTP id
 d75a77b69052e-55e99106468mr76551711cf.32.1797022677331; 
 Fri, 11 Dec 2026 12:57:57 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e9a427cd7sm25200861cf.0.2026.12.11.12.57.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 12:57:56 -0800 (PST)
Message-ID: <56dce2de-e478-4b78-98c4-9cb89973a3db@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:57:54 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/6] target/riscv: Preserve access faults during VS PTE
 A/D translation
To: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, chao.liu@processmission.com
References: <cover.1797002765.git.zhiwei_liu@linux.alibaba.com>
 <4cbd60cb580be63584cf09a70e8480cadac74e39.1797002765.git.zhiwei_liu@linux.alibaba.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <4cbd60cb580be63584cf09a70e8480cadac74e39.1797002765.git.zhiwei_liu@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4MyBTYWx0ZWRfX9Zpar9hkAVN/
 OBlMXceKKJnosHiE3A3PNY1VJ2PpkRlnJF4qYRnU1hhjd9OWOnA89yQ67k/dJeCHbeg3eeQ+9aY
 9gqLjKHO7F++fkgSQaa5lIIDrKeljwU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4MyBTYWx0ZWRfXzFkZRhCz+k3f
 2JiRXsaudsDsxZNVT2wOQzucWoS+OrBX4U2N1UQYGEzgXkB8nZWGLGSxIZOnSBE6g6GjMCR4N+J
 SZZiGepVcPLCp90Q+HXfwDh032+0mE2tS8cBmMG+tLHr5kTHiUARIlY5vOyy/FsWoeFnIqCqdAN
 ScN+Bt2yLfnwvfvDhATLOHIgNi4uylwaKbQSLrin610GtuATw03UqpzjwOZUicyBzyw4/gcPSpU
 1G7RvEhr3vJcEdkM6p0ZWlsyl7boTItHhBnHdQGf9JbS33rTIKj6mAnH99MrLr+2bCesCr2OgOL
 CSeENtvrlxBCbsm1qSLiD9e1acCo8lpFm3WpIkdXw/JVPSA/kFLjFjdGfrRSZBZ5MLNP1fX4EkO
 nKTxkXJPOFIUW4ujkNRz2UnMg4lgFZwsvllN5Hgu7u1QBJYk7I6oRhGCVvEceUImFagdNGVM8pD
 Js0bob76kFxNu55x4Rg==
X-Authority-Analysis: v=2.4 cv=BeFNQbt2 c=1 sm=1 tr=0 ts=6b1c63d6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=SRrdq9N9AAAA:8 a=EUspDBNiAAAA:8 a=WulURwI_Gn-LLIJ29awA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: Cf1ugVN9RBPDX5NhAOhaXvOeocDG1KOz
X-Proofpoint-GUID: Cf1ugVN9RBPDX5NhAOhaXvOeocDG1KOz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110083
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 12:56 PM, LIU Zhiwei wrote:
> Updating a VS PTE's A/D bits requires G-stage translation of that PTE's
> guest-physical address with store access. This translation can itself
> need to set a G-stage PTE's D bit. A PMP denial of that physical write
> returns TRANSLATE_PMP_FAIL, but the VS walker replaces the result with
> TRANSLATE_G_STAGE_FAIL and records the VS PTE guest-physical address.
> The original access then reports a guest-page fault even though the
> mapping is valid and a physical page-table access was rejected. A PMA
> error returned by this recursive call is lost in the same way.
> 
> Apply the physical-access-fault helper to the A/D translation result.
> Return PMP and PMA failures before setting fault_pte_addr, as in the
> VS PTE read path. Keeping the result lets the existing exception code
> select the access fault for the original operation. For example, a load
> whose implicit A/D update fails must still raise a load access fault,
> even though the recursive translation used store access. The guest
> physical fault address stays zero for this physical access error.
> 
> Leave other G-stage failures on the existing guest-page-fault path.
> This changes error propagation, not the conditions for updating A/D
> bits or the atomic PTE write. The next commit extends the regression
> with a PMP-denied G-stage D-bit update after a successful read walk.
> 
> Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/cpu_helper.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 90a3731214..548879ee6a 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1549,6 +1549,9 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>                                                  MMUIdx_U, false, true,
>                                                  is_debug, false);
>               if (gpa_ret != TRANSLATE_SUCCESS) {
> +                if (is_physical_access_fault(gpa_ret)) {
> +                    return gpa_ret;
> +                }
>                   if (fault_pte_addr) {
>                       *fault_pte_addr = pte_gpa >> 2;
>                   }


