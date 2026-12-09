Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840D9606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=abEAyH3a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KIFwXUlh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbHMu-0000gF-Kz; Wed, 09 Dec 2026 08:06:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbHMn-0000fa-B9
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 08:05:53 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbHMl-0006F1-Ir
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 08:05:53 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9BEhPP1062884
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 13:05:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /22qe9D2C9ruHt10Ccq9R59/6IBPdA6rIkiPbuZKG6g=; b=abEAyH3aT2c181wY
 d7El6TNg9ojs8rTOlpjvRzPSsE4+anpRZEuz/jg8jaBgcD9uOoGCvFFLpxM0Cz51
 o7JAYnkZp+0TrM22hiixtaxu4osaU2qRIu7yrlXZK8psqxtbbWQtZ5c5AgEOARRz
 uNapZpB0CL0P5uzAeUPzD9GtiezodWS6A1ni/RLPfYlnj2JV+uTfo4ExQM8Dzafj
 q5G/htPqmyarrxi4zX8g9h7JX/Msco0iYFnhRF9ji3MOv+WSGo5Pc4gl5/hiOKDC
 76bUFEbeQ+0BlWsuRKrcz1ybSAjRa5jTeCPlJNwgeO8FzDe3sGNPTcsoyJ2mOVFe
 mZZ8Hw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqrcp9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 13:05:48 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b588e4bd7fso1424758c88.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 05:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796821548; x=1797426348; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/22qe9D2C9ruHt10Ccq9R59/6IBPdA6rIkiPbuZKG6g=;
 b=KIFwXUlhsob/nWdJOZJrtXjYgyXpRzk60lsK+1wv0W0zhrQW24+UAS3ZnLSWAoZHN2
 2PwIsnegFe8yLvbtgvG1EoWzHiSuU/f1KBYjTCNJhuE3TFKe19EoJh9lYtTaMLvLtulG
 VlNUk+lOoRKe5O7XwDi+jSJ25NhEzlIW1J1lp2ys+Aj74lYZdG4pZKekVLnRXqY/OC7z
 iHN7d8/TX05CPpk4VtWjLrWVdPxQrS8tKVBdDNe48ZW2jYGfLT6vDNBjT8I/mFVnRKz/
 xszkOm0frElY2iOVjaiPFUiX00VXxHdG8G8JyLP9Aeh46bXOSReonSQenGLx3D/b6nPe
 3gyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796821548; x=1797426348;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/22qe9D2C9ruHt10Ccq9R59/6IBPdA6rIkiPbuZKG6g=;
 b=R5tPKuAZSGBBBAGhsETtMsRKSnQImrs30nAIoQpz7NKhm2Xzoe2xbU1fQYZ47oOPok
 76bD9Cc/Ev7pa55CB9b5jZ44n1EYRK80hFHFKvG6KSA3snNYc/pRXrhQqZaXs8nuhfqU
 emDimqiBN5FCI44Dm/B5ys2273E+khjyGyIrhHl394rG0R44glutDqkllL7XcZHQDCuQ
 VJQVf2ijlMdmHS8g2cb/m5tTp3hDq1EtUgeldjK0vyDtB8OV53AZlTGlR0eVsilmiY93
 0MO1dWLtPWAO/IULqkaFtFJJrlBocvYRp7KfgCczejdsNgMP2ZZOJRvW977z3C4rOtv0
 +9fQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEgdBncr9TwCDDu+enUJ1chZ+f8E700IZRJhWtlmdHT2Y8lyg4xF148S0hU1Iz6wb6cKgLc3H8UjRE5@nongnu.org
X-Gm-Message-State: APuU4Z/kNZ8ouYAdndKhkqz/fSUKIRmOuBxfHgL7ahcnrrQAM4Wk0WgR
 MTmPj8grZxR4kCvmr1a4Bl+oDebmWTqZzTSCko1hb8OFybSpqO+vfDRI0IHxijyYBsaJUBCpkeW
 u/5n/YR3ocSMToF6aCoPIaGLRcN+vHvc0Eb1zfjJodjw9Gz7giFZUhzfczg==
X-Gm-Gg: AZFdTZdk4vTHm4HpMTqnS9O8cfYVTbWggGB2cauf1uWJ+n/F/6k6ReFOp5AjHnkpkVd
 t+WQEIV9yu1k5mgAjuxxDVEFnV6WmgbgqQe8cv4Qu3fmBftSImi4hRHeIqSmIBvZBo2CueZjfDM
 B+L81CFVqmKYrBHWWyU5RNqBQJq2higYrjHgP8LZt8wXd+/Wb7mIzIAqZ+j8v8k30aZ1W7wTcgd
 E5Ked/1H1c7LvJIdK/pCHdfpWnLipvVhekjMXjeGcxsDRN0xEmXj0+CmR4xkaHw8Ujfk3cdS7lC
 jgPIENGpj7n9aL9/BRP2tvqpkOrkhNZcT5xuvxVsaI5Ed2Nni/SUjPscce40B63wciYJiciQRVl
 2ujt82KwMTIDlkZC6Fl+ybxmr7fuHVNeiJFxbF5HDSjIzTNbZ98XJKplbDfPObtiEhTydtpyZMQ
 VSVttZKJ3s
X-Received: by 2002:a05:701b:4653:b0:1b0:430d:d81c with SMTP id
 a92af1059eb24-1b5fe857c5cmr2004657c88.25.1796821547762; 
 Wed, 09 Dec 2026 05:05:47 -0800 (PST)
X-Received: by 2002:a05:701b:4653:b0:1b0:430d:d81c with SMTP id
 a92af1059eb24-1b5fe857c5cmr2004632c88.25.1796821547019; 
 Wed, 09 Dec 2026 05:05:47 -0800 (PST)
Received: from [192.168.68.101] ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5fe5a16ccsm8958590c88.2.2026.12.09.05.05.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 05:05:46 -0800 (PST)
Message-ID: <9c9ba02c-4336-4038-8dbc-9f70fc789969@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:05:42 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/5] target/riscv: fix privilege, PMP, CFI, envcfg
 checks
To: wangyang <wangyang25@otcaix.iscas.ac.cn>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, christoph.muellner@vrull.eu
References: <20261014162930.251-1-wangyang25@otcaix.iscas.ac.cn>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261014162930.251-1-wangyang25@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19522c cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=NEAV23lmAAAA:8 a=r-gHShgbyf953HgGw2wA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfXxsPHeM1hh1Xl
 Ub2X8G+m0ugmgs1+NCeqFepM5bvyZup9h6p4owsl6yEu0zPwbgRKCi+pVxFzIXF3oMLBGC/95I0
 DJQS9fxIYal7TJIXUVkqlZnl5jqE7xc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX3N3oocavr7Tu
 pfyts1e0qlQ7hfJYuMyGzqUtH6Bezu/Zce0qi1j5AFczsVwesUmGcke8thGFCFQsXfhnzaqTGo6
 mwbjeJacIdeJFT4tk+CM6GdsWXQGl6u0mAFtWXGK8+Y3eKyblUKX5COnHnHrIY0KyaJu1DQzPa2
 b50epFZpWvHg7GNSlwBM7jch7FZmxyDmiY0xQtv8olA6iifCZGIJk1RiYnCZSf2XlNj6ff6InN2
 2lCTQzq0FpmPqRgKajs/LonKTbdTEzpP1sxhMFlja8VFlWULFcWFUm1zzxgiKSzi6b/UWj8uzrK
 N0CqMNAP8C0e4/1zy/x0e0ms49u2L9yoNoA1+JYvPLWqUdzvyFKbPtLm1rRfZXp/PMYk6p53aH1
 Uee7W+2vVSB8XuEKa/Wcs7ZvORHM9/xr0cN22AngJcPwNXBtkVcseRFtbMcfHiJ2z+wK65BcOXd
 irKutv40Oq7E1L3mECw==
X-Proofpoint-ORIG-GUID: J5_6wSlr0CFynGekSxqUimWzo8GgAo76
X-Proofpoint-GUID: J5_6wSlr0CFynGekSxqUimWzo8GgAo76
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090049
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ping

Alistair, I think we forgot this series.  It's fully acked and ready to go.

wangyang, if you could please rebase these patches on top of this branch:

https://github.com/alistair23/qemu  , branch riscv-to-apply.next

And re-send them as v6 that would be terrific.


Thanks,
Daniel

On 10/14/2026 1:29 PM, wangyang wrote:
> This series fixes five independent RISC-V emulation issues in the
> XTheadCmo, XTheadBb, HLVX/PMP, Zicfilp, and environment-configuration
> paths.
> 
> The first two patches correct XThead instruction handling. The third
> adds the missing final PMP read check for HLVX. The fourth fixes
> Zicfilp exception priority for tracked misaligned JALR targets. The
> fifth canonicalizes reserved CBIE encoding while preserving the
> defined CBIE=11 encoding.
> 
> This series is based on 209b2afaface001c7d4d981e38f186afe7b24a50.
> 
> Validation performed:
> 
>    - QEMU 11.1.1 baseline and patched test-case replays passed.
>    - HLVX.HU and HLVX.WU execute-only PMP cases and tracked and
>      untracked misaligned JALR controls were checked.
>    - Every intermediate patch state built for qemu-system-riscv32,
>      qemu-system-riscv64, qemu-riscv32, and qemu-riscv64.
>    - RV32 XTheadBb imm6 0, 31, 32, and 63 cases pass with the
>      extension enabled and remain illegal when it is disabled.
>    - The series passes checkpatch.pl, git diff --check, and
>      independent apply checks.
> 
> Changes since v4:
> 
>    - Patch 2 masks the shift amount in the translator again, as
>      suggested by Richard Henderson, instead of splitting the decodetree
>      pattern. The original code and its Reviewed-by tag are restored.
>    - Patches 3 and 5 carry the Reviewed-by tags they received during
>      review of v3; both patches are byte-identical to the reviewed
>      version.
>    - Reword the test descriptions in the commit messages to refer to
>      test cases, as requested during review.
> 
> wangyang (5):
>    target/riscv: enforce XTheadCmo U-mode privilege checks
>    target/riscv: mask RV32 XTheadBb th.srri shift amount
>    target/riscv: require read permission for HLVX accesses
>    target/riscv: prioritize Zicfilp checks for misaligned JALR
>    target/riscv: canonicalize reserved CBIE encoding
> 
>   target/riscv/internals.h                      |  6 ++++
>   target/riscv/tcg/cpu_helper.c                 | 24 ++++++++++-----
>   target/riscv/tcg/csr.c                        | 29 +++++++++++++++++++
>   target/riscv/tcg/insn_trans/trans_rvi.c.inc   |  9 +++++-
>   .../riscv/tcg/insn_trans/trans_xthead.c.inc   |  5 ++--
>   target/riscv/tcg/op_helper.c                  | 11 ++++---
>   6 files changed, 67 insertions(+), 17 deletions(-)
> 


