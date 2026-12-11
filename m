Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C17606A32F
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QX80oHAj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDoLcXsa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc7hX-0003Il-22; Fri, 11 Dec 2026 15:58:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc7hQ-0003CI-SO
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 15:58:41 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc7hO-00089R-CR
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 15:58:40 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBK7d0J1598276
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 20:58:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0mqh4eReohYNDOMyXlAKstpABy02utK1L+QFdDEj1IA=; b=QX80oHAjc2s5ylzy
 nPIFcbx+9Icx/jm8j/tA8y+8880ick78wmWCYIm9gcoDwvj1YB5PVmD/04jmdrTt
 qIySgCTLsxre1SB2jf0fLe/rZ9b0iQzPsvyO4nm0jy6hVNFham1KYF5ywlAQlxM9
 BjFjqQpAprLdlzYCdpPXMk/SOx0YWLu3G+0mp9tMeSBYUb1sy3Td7o0V4H4t7aTF
 qypb9aDv46j011MyoQoRJILguujuXAi5i80cJxMFaVLYmtDi9eamc7ct0n72Ik01
 OtrmNsgR4leyDVOFi967mo6z8iK6soFwSQocSxuUHSku1PgDFK+mhgA6GycJVzst
 NHPdNA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt938j3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 20:58:37 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-921e4a71d6cso23291946d6.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 12:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797022715; x=1797627515; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0mqh4eReohYNDOMyXlAKstpABy02utK1L+QFdDEj1IA=;
 b=eDoLcXsaJtVG50oUzD/hjNy8wYyUxeOS/EdinFdSFuqDbxgY+ue3ixFJoLZ/dcoPTV
 w7Y1/G7AmqNI3taDY0MLbUD01xRODwbhz9DuMH/ruAZL2Ayhknu3I68PNYFYniaKm2y5
 xgg6V4Bs3U+ZfKUwwwSy1yibjjadbpwZYqdY+/HGHgOrXAfr+l25oNhucm4cOiIWMihC
 2b5029a24ruLU0pHyb616D+pD9G6CVvMyFEPs/+dghtlM2CIt37rgk8pOo8Asx5LNOeE
 PL9x+LdBZkAsuKtmn+utVCxfgNPtiNT6XCzvpiwnuIY+b7PxNjQXBkt3+VKOlbp/8Y6e
 gRXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797022715; x=1797627515;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0mqh4eReohYNDOMyXlAKstpABy02utK1L+QFdDEj1IA=;
 b=SkCvlB+smaGVPOrptJKmZCReskUwqs2ak+d4UhBMHFUvsuWZDd8ErW+5L6DdP+/h1d
 tea072uqDykeof6Mh+4R/6xjMTcWY677NbF3hTqphJ5gMfP5zTKX8V7XX27auYVHZGwj
 VLiEZ+JuYPbxAWuRLNst+mcaUDqbBgqp8lzp26d3YOxSfceiK0GWUecLOPvPyXhUiMV5
 0jywY9Mqvi/aeW2TxIFn/Zli9ttfhbKTuvlDj9gBAtLsZWjW/GwgakKqFdlvX3s0F8Pf
 8U8owMZ/zU3bTrq9p1PCOfZXVmGSsRoPZu12FEp/ZU5gmUO7DLyExGasS1fb+Fv3O01+
 nkMA==
X-Forwarded-Encrypted: i=1;
 AL+hErHMFa6oEKRlKGxHavhU59r2t0AmugaWm/SxBwFWDJMdVeFVUzVfiZSDphbQyKrEDKTQAwCHfRMBETNR@nongnu.org
X-Gm-Message-State: APuU4Z9HX3RMDl7J8Sbc08LDHJ9i8WHiSprR8bPIIfdcwYW0P8VKQS4k
 mQLx6dSMR3Y8C4Qk8xTaBTQ2jUVSN1A/s9+VSoGs+51BvGiRGmBO5U/R5RvvwEcpaPFQ+kF/wKO
 IEZ4hSkSMwPGRjI32hx/ZvkEBCBrxj/7hZKQ6L7bzgR6HEwIbIkj82JZNZQ==
X-Gm-Gg: AZFdTZejyDcrUGfW6lKk4vRGJvDnYlttA36nurZ3nIGJAa88U5rFKdb4/5gK1UOezsh
 V3hbaXj/VlviwN9sotmxaN9Wn5gjLgPUB7Rp/eGB0Hib93+9r3yE7yHBeqkbUBsPqDOUP3owY3a
 XP2dyYgLyV4Zu7g7FR5ekwdCPaHicuxnhwYYa6zXuR94NB8y+V0GitiMrokK8cSVjtunG3wkzJS
 AnYRMtQT/njYoPglb/F7UVLLcDHvz7vum9i+Y2kDnbhWpmHhgMV6oWPvjkwkjbf0FfdsF9TFMr8
 +zEGgwcU86vhhiBYM9s1idgUJDpanT3aTUMNRDHnupRczrtgMT65UfkR7bjFTKKvQIHAINg2QzU
 gyehlaN0uyfpo1jRQSpqFaWDXuRXUPoYA3T1Xu1XuuX4osXOukCj+coXNpvdYD4fNhWeG2+CNf5
 x8n/89j+VNfw==
X-Received: by 2002:a05:620a:4087:b0:94a:8f2c:9ee9 with SMTP id
 af79cd13be357-94ae6d7bf56mr564227985a.38.1797022715519; 
 Fri, 11 Dec 2026 12:58:35 -0800 (PST)
X-Received: by 2002:a05:620a:4087:b0:94a:8f2c:9ee9 with SMTP id
 af79cd13be357-94ae6d7bf56mr564224285a.38.1797022714982; 
 Fri, 11 Dec 2026 12:58:34 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae50f2e3csm321338985a.38.2026.12.11.12.58.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 12:58:34 -0800 (PST)
Message-ID: <3aa82d55-1873-45eb-a71a-4bfa8c130b3b@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:58:31 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/6] tests/tcg/riscv64: Check access faults during VS
 A/D updates
To: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, chao.liu@processmission.com
References: <cover.1797002765.git.zhiwei_liu@linux.alibaba.com>
 <e154b765ccff6a5f1804302091562f7e4d8935cd.1797002765.git.zhiwei_liu@linux.alibaba.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <e154b765ccff6a5f1804302091562f7e4d8935cd.1797002765.git.zhiwei_liu@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4MyBTYWx0ZWRfX+ky3dGfebz5/
 S+ldk4ErAuK+VVMbZ/xk0g42lrmnYBzGje05f3GeuXBTraDOJy229VvEz1xl2cdSg49cP7VIXhF
 hy+CmVQhCmp82DJ4NMsWu4BpSLwqXis=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c63fd cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=SRrdq9N9AAAA:8 a=EUspDBNiAAAA:8 a=zaJx1M8G4RG4LXkKlH0A:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: b5-YMFxXkCClY1m7BZWyYuWAHylKfa4Z
X-Proofpoint-ORIG-GUID: b5-YMFxXkCClY1m7BZWyYuWAHylKfa4Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4MyBTYWx0ZWRfXzf4ELxNU/lMR
 ThmO5cMqruVDYvS1/xPeaIqYuadnwxrP8hJANBpHTAAr7sr7kcap4Mr8A2JSDeB6PvS47owCi7Y
 N30SD+Icy6vGqaE5lw6rKSAO0AMtmpxsXbGLa2oIDUee0mq7/vge1XUAGlN2ZsDi1RlO6FhQsvj
 IpesAvEq6uOU0J9uNoy/zcL/QMjqHgm3T4CFjueZr3M4JNxzJmK285i1MWce7BbK4yPZbzQ4kLd
 hSPjmvhYCsHAvyxOvEbaCNLkCTA/rwC+S1vx4Ta2M3yF9uv5znBpTI42nqE7z0FiZjRK+DfP84t
 OZWpvAjGDTsd85xsCYu+CnG0Rp/0ctzjldwSWq2RulwuVWedP5L8sgk5WTyldZ94UEzRTsQPNDI
 70bRhARp0pJWRysuGscyfkurvnFLj3nH6rUAAbJllEQdWyGKMFtMrk2gKLLTMyePbp12S9ssJS5
 Dw76k7SDaymEBas8OzQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110083
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 12:56 PM, LIU Zhiwei wrote:
> Keep the G-stage mapping of the VS leaf PTE readable with A set and D
> clear. Writing back the VS PTE's A/D bits then requires a G-stage D-bit
> update, which PMP denies.
> 
> Check that guest loads and stores report the corresponding access fault,
> preserve the original virtual address in mtval, and leave mtval2 zero.
> Verify that the G-stage D bit stays clear. Before the preceding fix,
> the load reported a guest-page fault.
> 
> Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
> AI-used-for: tests
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv64/test-gstage-access-fault.S | 18 ++++++++++++++++++
>   1 file changed, 18 insertions(+)
> 
> diff --git a/tests/tcg/riscv64/test-gstage-access-fault.S b/tests/tcg/riscv64/test-gstage-access-fault.S
> index 61a0957270..e8ebb4b684 100644
> --- a/tests/tcg/riscv64/test-gstage-access-fault.S
> +++ b/tests/tcg/riscv64/test-gstage-access-fault.S
> @@ -184,6 +184,24 @@ _start:
>           TRY_FETCH 20, 8
>           WRITE_PTE (G_L0 + 0x20), (((VS_ROOT >> 12) << 10) | 0xdf)
>   
> +        /*
> +         * VS A/D updating re-runs G-stage with store semantics. Its leaf D
> +         * update is rejected by PMP, after the initial read walk succeeded.
> +         */
> +        WRITE_PTE (VS_L0 + 0x20), 0x200f
> +        WRITE_PTE (G_L0 + 0x30), (((VS_L0 >> 12) << 10) | 0x5f)
> +        PMP_PAGE G_L0, 1
> +        TRY_DATA 0, 5, 9
> +        TRY_DATA 1, 7, 10
> +        li t0, (G_L0 + 0x30)
> +        ld t1, 0(t0)
> +        andi t1, t1, 0x80
> +        li a0, 11
> +        bnez t1, fail
> +        PMP_ALL
> +        WRITE_PTE (VS_L0 + 0x20), 0x20cf
> +        WRITE_PTE (G_L0 + 0x30), (((VS_L0 >> 12) << 10) | 0xdf)
> +
>           /* An unmapped physical G-stage root produces PMA access faults. */
>           li t0, 0x8000000000090000
>           csrw hgatp, t0


