Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44C4606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dopedPpd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G+Unxlli
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeWXy-0001TM-BA; Fri, 18 Dec 2026 06:54:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeWXv-0001Jt-6R
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:54:47 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeWXs-0002wd-Dx
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:54:46 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfdnf471308
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:54:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 nO3EBV9ETnxtRLqXvojUn766xSKEyWhcqP3cq5JsdaI=; b=dopedPpdi8nFezTw
 NePlK09JImWy/e7aJR4k1nhq24M1oFE1XsGUXIoTLyAjfED12vhgV8nYp0zkCO7s
 pd1mFq+DHI4rAzt1KganeLsG2ieMLiVd/asYlKbJb67z3NtOC48AJY59TV0mvL3p
 2CFSMsHM7Ifvni3FNd4xAF8S0r+TszShyDDeNuznlbuHeQEQ3ky1BsSP+Uns6Ur3
 +djSSKwLDFzRgy2hJR9IlUIrOfTQxOs/jBUnfEuHIRkqB+4+hI1ack0vzKQ8t3oL
 BGi0SC0zSWostn9wzfNyszyKuZSbMd7TvIWwLJoV+Tk42eweYT9nWkJG6AJi3WUL
 fTz9vw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9t2k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:54:42 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94960131b4eso405005385a.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 03:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797594881; x=1798199681; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nO3EBV9ETnxtRLqXvojUn766xSKEyWhcqP3cq5JsdaI=;
 b=G+Unxlli1MSIf03vwCOQaioOieGhJxKzAI2MyOcDIEO29gZ85LtQ823FZZNFE7ZOjh
 tMAgEUv1C+NPIZ9yvxDyCtHomBErM1So0CPnp0ToLKf2b/wVEsEsakv5nvCHYv7aTz6H
 hz4A3PHgvkHAsRHzpE3pk+N3N8GfIG5mmDwSa1sJDeCQTWGkIJxxQbD0aVunFbBubeCa
 NeyrxcAM90w9RoW+x421XehM2G6eVphrg4gEww+qUjaYlDnOgJmsOwK7lfj35Z5SsCPL
 PCJPtB1hKvb9Z8ls4MyC2WaJPaEnbiwBxI2ASByM5SLIdNuqIh2FH9mK1p0zZQcKYiJg
 d4ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797594881; x=1798199681;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nO3EBV9ETnxtRLqXvojUn766xSKEyWhcqP3cq5JsdaI=;
 b=Y32o85LkCvx557IBTaOYGANX3TFgdy6QribSBtI5SvGt93+Uu8t06/+JnVcDGd1j2h
 gHO2aSkNQZzreEwsuU6RNrwPQ8JItQw8hnNSYxduT32K2332P8HzNoxyMkWfLUyBAUC2
 VXXI1SXQY1v9EcL1XteEsqckWUq+M7oxWNSucdEbAqTlEfFwnQUA23w3van4FvsbspMe
 Z6trI+kLRZdeDxnaDq0vZJlDGYZfOIlPgi+799IAAgpPZ4qIDTkuWqXv5tgZoRBI1AaB
 baavJX5iTAUKyF6ql574UTUCjwsKCmirFqxyI/NmxHA4RLpGRd62RvtbAoGSv5nBbRDj
 dSVQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH9TU44DlvXv+VcKOQuFvbJ0SNvcsgeH4e4Fp5M9Zk+16ZIChlZpuvCagfCxt0Qj4SQVAVZpgyloTfl@nongnu.org
X-Gm-Message-State: AB4q+uEtu+eRcpjpEj7MLhKc6IdLPIoC8IY6qPMQa1lJj0Et247dymZb
 CXlu103I3FTJC849UBfXV22kEqO3ljquZI61yGUadb63WybaID0k2M9gvDo5hxy1D1gI0LUjEBy
 WUbA79MLYRi+5uCZXcktGrCJ+j6mtsmaL3fq8Z8yz5rb9xZFNn3f9aM/KWA==
X-Gm-Gg: AZFdTZcj8cQhFZXP6FHvaBd0VhgZWac4Qbc1rmQRkoQjC4lO55UYHg44BwzCXlFSyFr
 qxe4E5j47kjW8QqIgyY7VU9fHfJHpZWOhFckIkwQxkeuERPT/AI7u3yzYiqNfkJUNCxO5kNQSge
 tQMR/r6OD/z/DS7cMe3PpP6hrWlnpcy8FqrzhgIPNu+31OJYnQ2TFUbGAJSrsk78w3RTi2Sj9c+
 TRUDGL0brY2CcDyzsxaGiWzx8ypKAyQ6qrgkfA9wxMtas8og8Ohixkj2Bhm89Prc3TYChgzc7p3
 IleQJO5N1B+O+dc3iNMIbtCfk5GkTRxZoq1pEYv8yDpFm5WpRTBJcZrpLey1ZQYjuO2grxNerSW
 WKq5oqTtLoaCbWa1tqm1+uR2yvDBdGmklzaksFK40q2wAf95rHSIrc3vL2/LhHAcirprAVlChtJ
 Ei/YGRd5jxuoXVnErCCavOJtgQSJiDQVEfUHdUG75WZMspbxZqhlY=
X-Received: by 2002:a05:620a:a487:b0:949:72c3:def2 with SMTP id
 af79cd13be357-94f13559a1cmr716583585a.69.1797594881551; 
 Fri, 18 Dec 2026 03:54:41 -0800 (PST)
X-Received: by 2002:a05:620a:a487:b0:949:72c3:def2 with SMTP id
 af79cd13be357-94f13559a1cmr716580585a.69.1797594880929; 
 Fri, 18 Dec 2026 03:54:40 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3e650327sm635845985a.24.2026.12.18.03.54.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 03:54:40 -0800 (PST)
Message-ID: <43c8a498-72cb-42e5-bc3d-ed3414612f37@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:54:36 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: Use host carry-less multiply for Zvbc
 helpers
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>, qemu-riscv@nongnu.org,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Chao Liu <chao.liu@processmission.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
References: <20261215223623.296-1-philmd@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261215223623.296-1-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX1uJTEhBI7+Lg
 pwNkU8x9ebmXXj+INgQWqXIeb8Yv9lSld3PtPD1MUghkpiNPuHY8S3rbWYas2iymQs3aVv9wcdI
 6kJK9hZvEzoRbfR5NNIOub9dgJ8XccA=
X-Proofpoint-GUID: iMDiWZLwWF6ZgCIuEZOvMEXNzJj79zRp
X-Proofpoint-ORIG-GUID: iMDiWZLwWF6ZgCIuEZOvMEXNzJj79zRp
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251f02 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Lo7vc7wH-usra2plS0MA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX1047EnI8TLor
 ZuerP0p8wnEaAtuK5RYL3ly6deS9AHTnmuo2QdRKipONBJngOjd6vE02riloIZrMrKTaLzZI0LG
 y6ORXs4KWf4zm68Mqway1eSaUW5eIK0DMPCA++XM2WTYQBP9SZfOI7s8QJO9DVV+CSAXwRR7T71
 618WXcUPPPrq7359iWj84KrWHdylMg0t5fNY5gsnwEiunej0EWtQnu8Du5/1ZEyq2IzxUEqCtSZ
 q/lxMhxDwQFX1fqQwvT5yQujUi7W8vvhFkfYnYGJnMuVv6Pakt584RbsCDcQpJPLUGWd+J9DY3l
 zzB8wGZLPMh3x1grE1O8i1VIVvAIucqzAVDAT6U7F7mJWX/ODzk8F74gp9++qAXZjvCzY7q6Egg
 2CGu2qgnJU8UBHXgU6VMPq+aIQb/ms7qTM/NrGWr0t27cO4l8I91SYt0yaVKjSnOklQpLDWZoc3
 cdXea8a/xgAUmWN9y+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047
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



On 12/15/2026 7:36 PM, Philippe Mathieu-Daudé wrote:
> Use clmul_64() for vclmul[h].{vv,vx} when the host has carry-less
> multiply instructions. Otherwise keep the single-half loops:
> clmul_64_gen() computes both halves and is slower.
> 
> Note: HAVE_CLMUL_ACCEL is evaluated twice, but the compiler merges
> the two; the outer one only selects the cheaper single-half software
> fallback.
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/vcrypto_helper.c | 9 +++++++++
>   1 file changed, 9 insertions(+)
> 
> diff --git a/target/riscv/tcg/vcrypto_helper.c b/target/riscv/tcg/vcrypto_helper.c
> index 9a0d9b4f536b..5136ed022251 100644
> --- a/target/riscv/tcg/vcrypto_helper.c
> +++ b/target/riscv/tcg/vcrypto_helper.c
> @@ -24,6 +24,7 @@
>   #include "cpu.h"
>   #include "crypto/aes.h"
>   #include "crypto/aes-round.h"
> +#include "crypto/clmul.h"
>   #include "crypto/sm4.h"
>   #include "exec/memop.h"
>   #include "exec/helper-proto.h"
> @@ -33,6 +34,10 @@
>   static uint64_t clmul64(uint64_t y, uint64_t x)
>   {
>       uint64_t result = 0;
> +
> +    if (HAVE_CLMUL_ACCEL) {
> +        return int128_getlo(clmul_64(y, x));
> +    }
>       for (int j = 63; j >= 0; j--) {
>           if ((y >> j) & 1) {
>               result ^= (x << j);
> @@ -44,6 +49,10 @@ static uint64_t clmul64(uint64_t y, uint64_t x)
>   static uint64_t clmulh64(uint64_t y, uint64_t x)
>   {
>       uint64_t result = 0;
> +
> +    if (HAVE_CLMUL_ACCEL) {
> +        return int128_gethi(clmul_64(y, x));
> +    }
>       for (int j = 63; j >= 1; j--) {
>           if ((y >> j) & 1) {
>               result ^= (x >> (64 - j));


