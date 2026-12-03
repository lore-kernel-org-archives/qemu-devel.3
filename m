Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68471606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GxwfosTd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f3/6gFZg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAXu-0002H3-3c; Thu, 03 Dec 2026 12:24:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAXm-0002G4-7U
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:24:32 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAXk-00036u-5c
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:24:29 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3Fma52264822
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 17:24:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 U5xruR4eE8xIdGODAdgDok6eHdooY7EKQVoBTXTt40A=; b=GxwfosTd5xWke/GV
 pXICus0U5EcAhamBsoxzDdEeaxpvz3+fEtdqVnORh4GY+PMRhx+t5QB/qQrudWu+
 AmuKEpg+12ZNTTLXm5fZtVoR0VG9xvSyjxHWUFczvAaRyyr3vRDJABKcW5OSeaIw
 x1puIaD44gTbY0mF1LJHJ6094uqBGCMV2hSyooSvVIn+JTpLdQBppX2lCr/sOxA4
 ryLHR93/QMISaJmx2Iw0SOueWTwp5sfD3aPLYYehcX94eqsO8S998SQMU47lBXwK
 4UnoHLkY/kp4QVLm6K+Gmpo4TtVphTXSl7Vpe75unoWT2qkeIUDAd9CpmnPvn3Pz
 ft27NQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5t3b6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 17:24:26 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1383723dfddso54271c88.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 09:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796318665; x=1796923465; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=U5xruR4eE8xIdGODAdgDok6eHdooY7EKQVoBTXTt40A=;
 b=f3/6gFZgVh68i3V0mtMIJD6va0yQymHBvcTABwte4PlKWhXjC92srKo9CA7ZH9ftPu
 Y1A/cP1CHaDofz3GgLALjdpgPGea7rFGc9PnDnZMjwAxf32xjeQJ1NSQSMttzIAlMbDt
 IymUJP/JidPT0JTRgxd73pBpu2i94oKh/X71zzXh16jivsbN/3v7r8CiwQVUP1GGwUYv
 ZDAsGP4PInC4z1xIuptlupe8MIOphs0XbP8IZ70/J52OfLzTlOEshKDTyS1XTx8almNd
 8vKfPYhdH3Brviqwjsja3BCUOkH9Z1eZUP8Yf+//JSh3fdv96O8O5ZEUij11pKElM/af
 9zgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318665; x=1796923465;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U5xruR4eE8xIdGODAdgDok6eHdooY7EKQVoBTXTt40A=;
 b=W0CmPGbqubWDJBhKsQqk6jWx5gVSrsocFbU3M++5e5mOV8g6cr3SzlHwwIAmKTgEzk
 3/l7+IMhCt2I7XnU6nGRLgfSJObF1C7cbnvnzztCr8JwHWrWRLzr5cua1KF1sPz5x/2e
 KFyJtl3KOgYEr0aiGpkW7tASdTSmUMBlPFgQNRM2N05ToBBw/7p1bbIDBQWzxA7w5jUF
 Vz6pUlzzaX0BD23qr/iqSkdbKqnDqMUgpMCkxvQQruYL3z1OTKHhHB1ekcWA1gIexXLX
 +lXyErj+4awIONE0+56Pa5NimB3E5fYdFfp0/uJ6XuIwbxn6RIpvN/dwyxjjYOGuMvZQ
 bdhA==
X-Forwarded-Encrypted: i=1;
 AL+hErGT0/iependL7VtcNn2W/x2mB8vi9m/UYFHJY8lh66WjgAxvf048cDpHyIudqPoCzH4fCSq4wUOVzwi@nongnu.org
X-Gm-Message-State: APuU4Z8TIpGK8XjfmXAtAkPWmYafHQLR/8iZ+B94I3pRySgb4qM3J61/
 mcZd73bHuyJ8pH832lt8izzYOZBQ+ajfS3nzU0wm1ECn9AmeyVGywXIAhfok9cbvhP/vv+PtSy8
 5YYUz8Batp9+yebj4wccy0DkkwqACv8l0OCISPwmZ3KERy29I5ejZ8mG2UA==
X-Gm-Gg: AZFdTZd0sqCNN2pZ3+A0O606ccoYvbWi35rLd1RhtFAyFh1+FLLrxwzyBaaJoiS/oUa
 mHGqXIrrv53sON1WCBCUsrOdyEmVgypboc+s56BpVwQmQeh77rg7mT+k7t3IVuF3RRA0OMTdwWQ
 CdgCMYVzgLpvmW3fgaBB8pzF3eoEBHxtW6xJsUqEKCGdoY+wnMPnuO8PtKYBTLZONT+yQs2NDbb
 yuLr47dLbpJhMy6dbR1ntJ73cjI3XHulXPxDsDDbCHXVcgqAIrNcWlbJphE1stlfsB+tqWNaLSX
 RmsQ6GatDlb0V/PHbQkwz05nxtpFGyfnHqe+NMwG26Q693xpAIWW5WVGZjrWQRmI/MNagu61IJJ
 jOWo/TBJn70hXamEhTPpH5PjEbPT926/7gfug+Y8N7UJ6NNQrab3m6pb1Ubz/HBNbKt3Y7Q4hDc
 MqIS66BfU=
X-Received: by 2002:a05:7022:ea8a:b0:1b5:8f84:57c1 with SMTP id
 a92af1059eb24-1b5cf4ca7c2mr2040149c88.21.1796318665147; 
 Thu, 03 Dec 2026 09:24:25 -0800 (PST)
X-Received: by 2002:a05:7022:ea8a:b0:1b5:8f84:57c1 with SMTP id
 a92af1059eb24-1b5cf4ca7c2mr2040119c88.21.1796318664331; 
 Thu, 03 Dec 2026 09:24:24 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm163124469c88.14.2026.12.03.09.24.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 09:24:23 -0800 (PST)
Message-ID: <17cf0c30-9484-4a7c-987c-e600ea5def4d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:24:20 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: Fix Sstc STIP/VSTIP handling in shared CSR
 helpers
To: Mingjie Zhu <zhumingjie.123@picoheart.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Yang Shen <shenyang.young@picoheart.com>,
 Ziang Wang <wangziang.ok@picoheart.com>
References: <20261125035601.51127-1-zhumingjie.123@picoheart.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261125035601.51127-1-zhumingjie.123@picoheart.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Xb8w0acu6nMa6_ar2OkzyxHQIF4_MikM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX1vvDJXn0b8Hl
 ZzKfKeAqqwCfKn+f2hcdnFwAQiVW3dH+LSiPjFRtk3GDpmGZpnC4nfy2881rPLquE3OZac0B65h
 cnPBFJKTxZovHHP8jMVPEKQq+MfsS1GdNTydw5mynEzUo5aa6gpmsYzhdaGZuV2ZzMNmOT9IVBx
 45b5byEl1lJOIXfL01WVYu3WRr1/j20krGEO5LL3qC1hhg1cB0LCTMTywQYfevj+z5T6B/rYCbT
 PFWGVA97xsEjqtsW3JEd78l2yiNGJASL94XyeGg5yohrWeBMMP3iuH1K9dKS2HTuYVeQIerW3Ke
 J9dMgUPUvalQC2M9WPo6sBnD0g8MxBmjIXYsYZuQzlLOsAadSQuW0jeK47JEw1SRFy0vYlL1dy9
 WGJaGT89uv3jkFjtiYUpRlmeW3VuQb6epR1DKEp7sguJn8UnG8cakUNOGl1YJvDDl0/LmSeZfRE
 +1TDbhD6ySi5GN4tTNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX5rNrLwxjbVd2
 XQzD9c9rn8b7HgCwSd2nrRXolyl1p4tlbD+nNKkHV8HuWXQYcWBSSV47jkzFki2VD/lUui6tp13
 ZMHOaXCxb6IaPEwF/nWnaFMMmtCx9Ks=
X-Proofpoint-ORIG-GUID: Xb8w0acu6nMa6_ar2OkzyxHQIF4_MikM
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b11a5ca cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=NEAV23lmAAAA:8 a=TxhyHGSeAAAA:8 a=2TNPKRVUOwK42EEldwoA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22 a=VRTRSrWG77IPp_BSX07q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030069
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

We have some code changes in mvip64 and friends that are already queued in this
tree:

https://github.com/alistair23/qemu.git , branch 'riscv-to-apply.next'


Can you please rebase the patch on top of that branch and re-send?  Thanks,

Daniel

On 11/25/2026 12:56 AM, Mingjie Zhu wrote:
> From: Yang Shen <shenyang.young@picoheart.com>
> 
> With Sstc enabled and STIP delegated to S-mode, an M-mode read of
> sip can incorrectly report STIP as zero even though the interrupt
> is pending in mip. With menvcfg.STCE=1, stimecmp=0 and
> mideleg[5]=1, the unpatched build returns mip=0xa0 but sip=0x0.
> Delegated STIP should be visible in sip (privileged specification
> Section 3.1.9), and with Sstc it reflects the stimecmp timer
> signal (Section 12.1.3), so sip should also report bit 5.
> 
> rmw_mvip64() is shared by sip and mvip accesses. Its alias_mask
> controls which bits are taken from mip when assembling the value
> for the current CSR view. The STIP exception is appropriate for
> mvip/mviph, but the env->priv == PRV_M condition also applies it
> to an M-mode read of sip. The timer remains pending in mip; only
> the value assembled for sip is wrong. Check csrno instead and
> apply this exception only to CSR_MVIP and CSR_MVIPH.
> 
> rmw_mip64() has a related problem for an M-mode write to hvip
> when both menvcfg.STCE and henvcfg.STCE are enabled. The old
> privilege-based condition does not distinguish hvip from the
> other CSR views using this helper and therefore masks VSTIP from
> the write. However, hvip.VSTIP is a writable software-injection
> bit (Section 15.2.3). It is distinct from hip.VSTIP, the read-only
> OR of the VS timer signal and the software-injected bit;
> mip.VSTIP aliases hip.VSTIP (Section 15.4.3), rather than naming
> the hvip injection input.
> 
> On RV64, setting vstimecmp to all ones keeps the VS timer from
> expiring during the test, isolating the software-injection input.
> An M-mode write of hvip.VSTIP=1 then leaves bit 6 clear in the
> unpatched build, while the patched build reads it back as set.
> Within the existing Sstc and menvcfg.STCE handling in this
> helper, mask VSTIP only when the access is not through
> hvip/hviph and henvcfg.STCE is enabled.
> 
> Also drop the privilege-level condition from the STIP write mask.
> For ordinary sip writes, the outer writable mask already prevents
> software from modifying STIP.
> 
> Signed-off-by: Yang Shen <shenyang.young@picoheart.com>
> Signed-off-by: Ziang Wang <wangziang.ok@picoheart.com>
> Signed-off-by: Mingjie Zhu <zhumingjie.123@picoheart.com>
> ---
> Validation used a local bare-metal RISC-V probe; it is not
> included in this submission as an upstream regression test.
> 
> The unpatched reference was built from upstream master
> 8f66cb7904. The patched build was based on upstream master
> 2bfbe39d0f plus this change. These are two separately recorded
> builds, not before-and-after builds from the same baseline commit.
> 
> With the VS timer not pending, the patched build reads back bit 6
> as set after software writes hvip.VSTIP=1. When the VS timer is
> already pending, hvip.VSTIP still reads back as zero after such a
> write; this known limitation remains outside the scope of the
> change.
> 
>   target/riscv/tcg/csr.c | 33 ++++++++++++++++++++++++---------
>   1 file changed, 24 insertions(+), 9 deletions(-)
> 
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index af444e3e6f..121b7b9624 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -3999,15 +3999,27 @@ static RISCVException rmw_mip64(CPURISCVState *env, int csrno,
>           new_val |= env->external_seip * MIP_SEIP;
>       }
>   
> -    if (riscv_cpu_cfg(env)->ext_sstc && (env->priv == PRV_M) &&
> +    if (riscv_cpu_cfg(env)->ext_sstc &&
>           get_field(env->menvcfg, MENVCFG_STCE)) {
> -        /* sstc extension forbids STIP & VSTIP to be writeable in mip */
> -
> -        /* STIP is not writable when menvcfg.STCE is enabled. */
> +        /*
> +         * With Sstc active, mip.STIP is read-only and driven by stimecmp,
> +         * so drop software writes to STIP regardless of privilege level
> +         * or which CSR view (mip/sip) the write arrives through.
> +         *
> +         * VSTIP is different: hvip.VSTIP stays a writable software
> +         * injection source (hip.VSTIP is the logical-OR of hvip.VSTIP
> +         * and the vstimecmp timer signal, which QEMU keeps separately in
> +         * env->vstime_irq and ORs in on read below). Blocking hvip
> +         * writes here would both disable legal VS timer injection from
> +         * HS-mode and leave a previously injected bit stuck in env->mip,
> +         * uncleanable from M-mode. Only block the mip view of VSTIP
> +         * (an alias of the read-only hip.VSTIP), and only when
> +         * vstimecmp is active for the guest, matching upstream commit
> +         * 3cb2edae7401 ("target/riscv: Fix VSTIP bit in sstc extension.").
> +         */
>           mask = mask & ~MIP_STIP;
> -
> -        /* VSTIP is not writable when both [mh]envcfg.STCE are enabled. */
> -        if (get_field(env->henvcfg, HENVCFG_STCE)) {
> +        if (csrno != CSR_HVIP && csrno != CSR_HVIPH &&
> +            get_field(env->henvcfg, HENVCFG_STCE)) {
>               mask = mask & ~MIP_VSTIP;
>           }
>       }
> @@ -4126,9 +4138,12 @@ static RISCVException rmw_mvip64(CPURISCVState *env, int csrno,
>   
>       /*
>        * If sstc is present, mvip.STIP is not an alias of mip.STIP so clear
> -     * that our in mip returned value.
> +     * that our in mip returned value. This only applies to accesses to
> +     * mvip itself (an M-mode-only CSR, so no privilege check is needed);
> +     * for the sip view an interrupt delegated via mideleg must keep the
> +     * (read-only, stimecmp-driven) mip.STIP state visible to S-mode.
>        */
> -    if (cpu->cfg.ext_sstc && (env->priv == PRV_M) &&
> +    if (cpu->cfg.ext_sstc && (csrno == CSR_MVIP || csrno == CSR_MVIPH) &&
>           get_field(env->menvcfg, MENVCFG_STCE)) {
>           alias_mask &= ~MIP_STIP;
>       }


