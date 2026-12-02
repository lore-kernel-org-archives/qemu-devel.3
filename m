Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0781606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k7BADRUT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G1nakcuN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYrwf-0006AJ-4A; Wed, 02 Dec 2026 16:32:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYrwZ-000659-Qg
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:32:53 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYrwY-0004lR-1a
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:32:51 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LGd6k1425039
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 21:32:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 O9PWyyMbLPaT11EEIbRlP+ZFg8vehtaQZ0U2J97h3AY=; b=k7BADRUT8ickBin3
 Ky9+uwnNGwwCOHVBMj97AtWySddRCOKCcJ0hIxvqV/YU9pH6H1pz4ClpZ3nkk5mW
 bYZVlv+sEoejtfxBhhn5ResJgznEj2YHu47h2drAFK4Ypr+2fw763heenQ5y+bdl
 rhoet12yxKE4xmX3KkOUPnw4PU/w6+9bMAl80jgaNqKCAO1kSrJtJojJb2lyDV3k
 VqcnkZ+8Y/melVEMO+H0HPsaIjA4klKrUJe9JrI2P1Bom9i097o8blYzHBNps78D
 rPsYCZTMWSYpgeO1iSGjj5ZGZbHiiV5i65+6QffsdMPdzNG9KWyVOkua/lXDNOJm
 YIMBTw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamyp9r0x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:32:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9496ff065bcso534793085a.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 13:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796247168; x=1796851968; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=O9PWyyMbLPaT11EEIbRlP+ZFg8vehtaQZ0U2J97h3AY=;
 b=G1nakcuNlis3U3puMDTXqg1Z5l7QfoqzlDlc71vGUip9us69p9WFy3X+TUOlL8jN0G
 xs346dSJZZLPlRBTozS4Ghzi4GHp62u89nSg/orvD7pbsymkMNxgJX0Pq7/o8Rs61xBv
 PfG/iIuSpLXFmaKuajQJvMp/IO/aEszvQJkGidfXSP5nQBmcvzTt/C0n1OAfZtgQDTb+
 bJnwRhoEQV1CssS1yps+76j097E+CnpwowcL5And3XTJg5d1PLLv2KwWfzCNvMzuCTfa
 RCuNu7x2MJHHnhsXqYy3VrPHz6JeuSsgFPA3NRHzaBV6LSc3ydgW3iEyz2eLlZOWPhPA
 Kdcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796247168; x=1796851968;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O9PWyyMbLPaT11EEIbRlP+ZFg8vehtaQZ0U2J97h3AY=;
 b=Q/O5/17OvmFN62fkmiTUJbL80CR9JDkzq6aL1VtThIKrJSf0A+CFvlqNreVRnwuyj5
 7pTuoVfQqFr9LObXAgqjL9swORA4cjr0hc9K9ShTvFbWsX33TO4S7C0TvhXUWRHtySsd
 xMDh8jx8NqCnVS1YiGgWYBZoYIb7Ke/N5jd6raQho6pn2CS3zh4tkxL7ylxj7lI3/iHh
 Io/vIbISUwKaoqqaNa7LXJid7RLMkVErk5yO4dovtic0zd8PtQl3w5BlJx98hP4OFDXu
 h5t9SnO/9A+UGBgB77v7sLPX6xubkf8DEJphmZE/vhYwkhI+uzf59IvFg8l6KtoIVTQZ
 v27A==
X-Forwarded-Encrypted: i=1;
 AL+hErFykYT9HkbIGS5+wPSuaCu4LepPw3WJo/5E/U++NUVd8TpTg3VKWP19poQIUsikaa+OpNudkDhZ2Y5B@nongnu.org
X-Gm-Message-State: APuU4Z/ZPTP6we6g5bMaKwxVS1vJZMIdRuESYgZhUWUEX+DMOUx5MHbC
 jB+lMTW2DrESciDKjxHEmnd7ucFmPxxeJ9QvHqUyChbP7zAwDGZS7vOCN6pHydXD9JS7XCQXvWo
 cy221cgbkfM/EvttZa6EBQ33AWgJ4AyiX6KO8S807mfrIhBXvlQHgwcav/JlhmA14HQ==
X-Gm-Gg: AZFdTZfS4/lWESTGLHuVoqsT/UiIQnxLII7O0de2aFg5mwwB/g7yxLaWa0ZnipKO1Sn
 urR4uXxmm1py+8wzPv41dynGSCGstKeKMW+2PYWB6tZv0F+Mgvue8gYzrBVcH4AVhAyQK7FFJVJ
 nCqns9u08g/dVpX078Y0w3lLheShJWQ8JUouwqNdbntH3VyA8n10B5/FmDp8Ae2va6JGv5JtQdv
 kqFs/RmfQQfI6hfOXmTHHiXyWt91f0HbcI+XroDAflrEUUk+ojIOnF4q+3gaDV95xXT59HeEX7S
 x/akAyQm616i3999wUwEJWuhpWEl1sRK+wi/9EVd5p9wvYQ2vNhSE2/HkLbQdLYnQZe6KLRAmEH
 +inZliOhVHi6xxoNSspmISGqR/lYjdqdfmWWWCHc4hXYJTKqqJLRKfXNfM6Cax4WYWU37nP4tu0
 ZJsC+how==
X-Received: by 2002:a05:620a:700e:b0:949:735c:90c4 with SMTP id
 af79cd13be357-949bab1df97mr7386221085a.70.1796247167767; 
 Wed, 02 Dec 2026 13:32:47 -0800 (PST)
X-Received: by 2002:a05:620a:700e:b0:949:735c:90c4 with SMTP id
 af79cd13be357-949bab1df97mr7386217985a.70.1796247167296; 
 Wed, 02 Dec 2026 13:32:47 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110c3csm76866478f8f.36.2026.12.02.13.32.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 13:32:46 -0800 (PST)
Message-ID: <d38cb4d4-fdc3-42d3-a5e2-692e7d084dbe@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 22:32:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] whpx: i386: only do partition reset when exposed
Content-Language: en-US
To: Mohamed Mediouni <mohamed@unpredictable.fr>, qemu-devel@nongnu.org
Cc: Pedro Barbuda <pbarbuda@microsoft.com>
References: <20261125150952.48332-1-mohamed@unpredictable.fr>
 <20261125150952.48332-2-mohamed@unpredictable.fr>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261125150952.48332-2-mohamed@unpredictable.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfXxP9kO8eGhpsH
 LhMIf+plfm4xMq6pYTkxjkPAugrEAznvrKHNz1vGaQHBsYUHkJM3Ud7HbEx6F7On6EDtElarmi9
 yc2IH5hc83a9riTlT0R7Fo+pEU77WqE=
X-Proofpoint-GUID: lIRNN3EsVW2pnKsqS9dWiV_z1MvZJwb2
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b108e80 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=p0WdMEafAAAA:8 a=w9t8X4mMDdznJgzL9M0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: lIRNN3EsVW2pnKsqS9dWiV_z1MvZJwb2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX0gL7FyfXpg9N
 SdAznKsPL3TS8lfL1IEUKUQ19sx0yhWK5vw0E7DgLaS854CIqp34lBFt2qSBXz1BnpfmXB8b/wG
 JjZhYXpTGgy9+E5veyVKRRQnJcVtELSTUDAMh0kMV9t5ihrBAkzinib59VnjpbiahyUq196lur/
 5tgP5zRvVx/2odxd7PW/njmgbyPJSEcybksjbNbkdyURrxVmjISxLTxcN29ixfl806DK3n4E+aS
 +uu+jvNfBsLhJ+CDeGFVwMFuxRmSHfusmhhclPAi5fUC4yoag9XZ3zH60Jaq3e08WxuTZsmhVqb
 OJKdsZUdfrEeS1dYParKUzDFlHwBy9GflTqJsLZ2gMjM4mmGJgFEhQEWfq+MXVKhXfbjSq3Yfdj
 Rg2Rno7z1+fsY+5UW/Ci8roqzYQvxSvRza1HH/B1HznnZE477/FTrmQ483cQ51ySLLwqZZ/C9Ls
 7Jt3xozZvRF3XVrODsg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020085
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25/11/26 16:09, Mohamed Mediouni wrote:
> WHvResetPartition is not exposed before Windows 11 and
> Windows Server 2025.
> 
> It is also not exposed on Server 2022, which passes the
> legacy OS check otherwise.
> 
> As such, gate it behind availabilty of WHvResetPartition.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4908
> Fixes: 6275714a ("target/i386/whpx: handle processor reset”)
> Signed-off-by: Mohamed Mediouni <mohamed@unpredictable.fr>
> ---
>   target/i386/whpx/whpx-all.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/target/i386/whpx/whpx-all.c b/target/i386/whpx/whpx-all.c
> index df1c772eb3..6c6af6c4d5 100644
> --- a/target/i386/whpx/whpx-all.c
> +++ b/target/i386/whpx/whpx-all.c
> @@ -530,7 +530,8 @@ void whpx_set_registers(CPUState *cpu, WHPXStateLevel level)
>       assert(cpu_is_stopped(cpu) || qemu_cpu_is_self(cpu));
>   
>       /* Assumes that cpu_synchronize_all_post_reset() runs cpu 0 first. */
> -    if (level == WHPX_LEVEL_RESET_STATE && cpu->cpu_index == 0) {
> +    if (whp_dispatch.WHvResetPartition &&
> +        level == WHPX_LEVEL_RESET_STATE && cpu->cpu_index == 0) {
>           hr = whp_dispatch.WHvResetPartition(whpx->partition);
>           if (FAILED(hr)) {
>               error_report("WHPX: Failed to reset partition, hr=%08lx", hr);

should we also check for whp_dispatch.WHvResetPartition when updating
WHvRegisterInternalActivityState? There is a "This must follow
WHvResetPartition" comment.

