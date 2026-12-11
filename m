Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E84E606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nUBS3r3u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ULEo0/Of
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc2N3-0000w9-S3; Fri, 11 Dec 2026 10:17:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc2N2-0000vm-NJ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 10:17:16 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc2N1-0000kA-2S
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 10:17:16 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBEvMcj896974
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:17:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 5b/wbOClgaCZtMizkMZMCkuBv+3pJOIlURTa5KltURQ=; b=nUBS3r3uGoF/qfA+
 W2nlGqy6zOOQzmeWrRE8OPGMCMSqbanrK0zIur3S2aGwALMYiiOZhfJeCkD65SBb
 uY7R1wcC7YjNRaHgoNIyydseLzBpCWOigoTg2uPPUVKjJOUsSCkO0OhBtDShugNV
 PsIoJBJ4L3/XzEXyP5fc7VMWGPqhE8YaP7/vS6JtdQ0u8wjhDcVPLUEzctQF4UMW
 KjNWTSvDd9+RCGjQd9eI/l9n7G0TrVvAoEJf7LSn4LmCvr3hCgDFI2n+hIEqa+vR
 JRoy0vDuHQpnZ3W1aLgjVDO1YxH80843Y7BxMt/LrAIK3ixFTUz0TB70lia5Tws3
 +004TQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91uc4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:17:13 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-99e93ada888so607620241.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 07:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797002233; x=1797607033; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5b/wbOClgaCZtMizkMZMCkuBv+3pJOIlURTa5KltURQ=;
 b=ULEo0/OfAkFb0nw5uX43+wh7y0Tj4YxgXCXaa3C/aox9EuqwPS8EJJG5RuM07vri8w
 DU0QWyi6ySFB7W6tejL9/AoVZKcWo3ViOk4JHEK2CSVEdYGTNYV+Zo6iB6Qs2FiICaVX
 paLtshKf0RkrHCwHK4P0ZbmELaTAnGIJxgZQ94hBHyWkbJkNZnn8m3JusEUCizlDb/0f
 jsK+bxY94RUB92fr30QZlu6TPHJgjKPoCPcN08SfqyHRjBAn82jQoZiqAlubQ1T4FtG9
 FnnWKiCuhfar0R14UFM1ysMvXgpanhwwg60+T2J6hRyL6FEtIcuwbgqysQRCiqnXVF19
 q7+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797002233; x=1797607033;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5b/wbOClgaCZtMizkMZMCkuBv+3pJOIlURTa5KltURQ=;
 b=j9h8He+E+2yEal4Iz7Wk5YIwFfVNZ55dz+LaStG9jTn1+zrWuvjXGtflG6sFGcEPTf
 uo8usr7lb5vtGyYUyC9ZmmfneiF12DOIRKLoPwaaoQcStbloej7VUne3WcWhZvPZXShu
 rV44M5N7AdH2W5fv5AIRM+QuAR/IzTxOFKW6r61Sr2ZBN+kH16Ni5GImqFpdR72uaCDz
 MEutSIxGpWG9smI8xAYi1WVFEMTpd9Wcov3FL2RRe0jYZblH2+o0NXO5IBJtrZJ6F58o
 r4MvyfXfcU7cPwcenStTH6/4rj71NEqVh4+CE9p5lTTKwZ/97CZMKbdTuYzZmJKrUjYf
 28Zw==
X-Forwarded-Encrypted: i=1;
 AL+hErHKSbnm4M8QC+a+k3pc0ERPND8z44tIIjqJGEzSBI0Qy0rpUY4ONpu53hEOdAcUSsRfel42TxL6No4q@nongnu.org
X-Gm-Message-State: AB4q+uFa/2x4XaCokfI+Z1KT65sTQ47Zq1vr97WdJgJKTkCOA5uex3UX
 JfgC4YlLU0o/5sktZkpBUkm9fwQyJ5n9Bs+RmZzyWp3JWXsISRt3B6OTnavSZFERTy0Hd2uzCCt
 +f0TrJBfYjXkYOE0J/zQE8wngKUfya7B3Hl8miylAyPhuMZpwE4dN5GmTAw==
X-Gm-Gg: AZFdTZd5O31cAlqU02qJIbmW7FOD457mJ4iah80la1tgZu3YRCCxYXEWG5jsTpXOWYA
 x90yddqFx1RVrX37HRvwr3SXem5yYvVwPrKYHsRWhIZv9QlpnxjgUKvMwnrRDy/rysOIKtp4aTm
 6wVDWUXLRfY1Xl/z3a7n0I4YZ+ThAUnlaiLr55JucT4T9vk39cckii23wueSDTA3fVjnc1IBC5p
 kJ8nD30OJT7A40jZSv4aUV00KLJpbsQgNKT2XIDpZTQ08xXtC10W8l9NdMhKlHjhqYdF0wp7t1a
 /2SA9rbUmFn1eOyGNZA+N6YII/l6LXBjZ67rJ2YyCMBIbGHRKxPvJEm1XUqUYJEOY3rrClFEqSz
 wWm4zSfnTN0S50CATeqm7O5m+bLHqBmVZCiheW3n+OuMJaG9WW1p+zv5YI3GLJW7UZxoazTC7PN
 MGrCxpe472LbVIV+5DMQ==
X-Received: by 2002:a05:6102:548e:b0:7db:3648:b007 with SMTP id
 ada2fe7eead31-7db77d1addamr1115174137.32.1797002233062; 
 Fri, 11 Dec 2026 07:17:13 -0800 (PST)
X-Received: by 2002:a05:6102:548e:b0:7db:3648:b007 with SMTP id
 ada2fe7eead31-7db77d1addamr1115157137.32.1797002232592; 
 Fri, 11 Dec 2026 07:17:12 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e33f5f8b90sm6071200f8f.1.2026.12.11.07.17.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 07:17:11 -0800 (PST)
Message-ID: <3f2a7730-5af6-4f65-9213-2e4df2f7d3e1@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:17:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] hex queue
Content-Language: en-US
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org,
 richard.henderson@linaro.org, peter.maydell@linaro.org
References: <20261211135032.2476527-1-brian.cain@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261211135032.2476527-1-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX1jrY8LGF77nt
 HV2FanE6AldoiVgCaL3U6VPzl+arno8d/tML2SNFsagcLEGJWSBpVqRjLOlJPvHQM4MivBOeTUq
 HlvaKC1lijsRim9hZOvIBUuWliVtxj4=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c13f9 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=ID6ng7r3AAAA:8
 a=KalgNpos6DBLsGbcOHkA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
 a=cvBusfyB2V15izCimMoJ:22 a=AkheI1RvQwOzcTXhi5f4:22
X-Proofpoint-GUID: 4s0Uf4K7ZjDnfcJ50vITcPX9rHWyR6JN
X-Proofpoint-ORIG-GUID: 4s0Uf4K7ZjDnfcJ50vITcPX9rHWyR6JN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfXzLzxFa3TDfpd
 AszN8pWWO6u2x3nrriIe221/lRrTknrA5YkznqZZ1z5yMLDJhvsppv5/p2HM3OWNuRs+l0g3cdF
 3j6zWXE4skjg/NanfZpjUzznMChPwGlcvWloNahvy/eYiZ6s27qGIXb44rMZmBZ7mVWGdt67vJc
 RYwTmRbG7rjtgRV0hk9GP5ksAbR2zTklU7X1luwm7WJUuaw/6xscqx8GovSnERgZhLWZvtCdnuV
 nOJ6g1R1Ch9x8wp9d4AqfkWX6QPB/qu5EDkaNW7ot9KnBzELfU3OlSL7k3oO0IMpynUxzkxDjif
 tzQucW4IQ56sNtuSvps0dl7oEN8vqPBJ91+swhQE6e9f3qdoD7UePiQA68IKmcLdl6N9CGL81MG
 66h7lN09JmHXWr4SZEDNxLStgCEfQXepPBm9oJy1slO5NhjmkrNsO0S+ndAtoJbC/UPvFx+TPJU
 yKO2epeUJYt7n7Dlq3A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110060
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/26 14:50, Brian Cain wrote:
> The following changes since commit 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746:
> 
>    Update version for v11.2.0-rc4 release (2026-12-11 07:06:08 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/qualcomm/qemu tags/pull-hex-20261211
> 
> for you to fetch changes up to 4e5e5c2ff594b96ea6580e240f828e86929612de:
> 
>    target/hexagon: make SSR.CFI writable from v83 (2026-12-11 05:47:59 -0800)
> 
> ----------------------------------------------------------------
> hexagon: fix for CFI SSR.CFI mask

See 
https://lore.kernel.org/qemu-devel/bfcf23d9-9161-4c82-9941-5847b0e1b9ad@linaro.org/

Looking at git history, only security fixes are accepted after rc3,
and only critical security fixes after rc4 (reaching rc4 is already
exeptional, per https://wiki.qemu.org/Planning/ after rc3
"Release, or tag rc4 if needed").

> ----------------------------------------------------------------
> Brian Cain (1):
>        target/hexagon: make SSR.CFI writable from v83
> 
>   target/hexagon/gen_tcg_sys.h | 7 +++++--
>   target/hexagon/genptr.c      | 3 +++
>   2 files changed, 8 insertions(+), 2 deletions(-)


