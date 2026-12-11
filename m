Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07AA8606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DmNSRlpg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WNI1ZeoJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4ih-00007l-HT; Fri, 11 Dec 2026 12:47:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc4iW-0008R0-0J
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:47:37 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc4iU-0004uf-0d
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:47:35 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuTT4297974
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:47:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 o9ThG8V86zGuJk4fBcdLycpPPrL/grO7m1kFcZ6Hv5I=; b=DmNSRlpgmRyCL9WH
 WXjuWitEtE434Ucsj+9SspQfHiHPZSZmTTWD9s0aXKhxVdmy+pgPa2J5IVIC0nJB
 qUQ2aNZ9SWO+iVmiJQ13PbB7N65LgcoKrcrxo/gIJmCepXSO4KNHQDpzHrGikBvg
 Yo2V2JKzNlZnUDVua85W/Qkvq9zun5E8xeuXQZ268DOgOSCTmoYsl7y2C4dWbw97
 IYYRnkuCVfYxh+wWqWC5VBJL0Ayn5gFM0U31VeBwYAaRvyXA1qGW7iREs5ZWlD1z
 lSzky3Go31mneoP3hZt0HnFDAietz7xic1H3/1LoH20hPMR7oCso5TUXw/RUi9lw
 VsmunQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbbsc7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:47:32 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55d7544d113so23915301cf.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 09:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797011251; x=1797616051; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=o9ThG8V86zGuJk4fBcdLycpPPrL/grO7m1kFcZ6Hv5I=;
 b=WNI1ZeoJ/1ulHAPlj+rZphWvX4vJj92Kimv3dvJAylhg1VJxJauWxqoeMP4KsevYhs
 J/m/0UmeMVqVZ1WteYs8iHpq6z5iLVOxVmfKPfDwyc7fpfnsHwh2Bi30FwGslzi7yshN
 tD7VGz/1l/hu91ZFqNwvxToz6vcNHRTkqakkGymGazoI7mRxYunCwR8u71ZZquaGgcct
 9kzu0eUggkvmj64Xwv4hhg0VxtbpcQWItb6H6B7ZCdNuHzua3C8zNlGLVFhSY7G4f/eZ
 b75SgJXNehTWGJhOp2bpB9klAKQ3NHvLkdSeQOi4i8uAQk4nQToSAgWQT3/hJJUCOi0A
 jQxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797011251; x=1797616051;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o9ThG8V86zGuJk4fBcdLycpPPrL/grO7m1kFcZ6Hv5I=;
 b=xLOSUU/a5CSL79Eukxx+dnFD64OpT7QR+t/FoFFcDeeY+vtE95dYMa6cdK6Wxtwxmk
 DCEOidr/dxkNVoCVTDys2yxCLL6O3a2q3S5GMDG7rXXmLDnXvhDLT9UHoKbncf2mClxj
 8lhPIfAy/KuyzpnPZJi3L/1L2REOG4DfvD+NhBRkeoYiNaTRXWfmoYPWOGD+c6zx/R3z
 DOj3R+MNnZzCrqbyr63ODIG7zUa71kJnI+OZ2meUt1Dh+RlYBdhxqisfBd+z7T8wtscf
 O6/HCQClSkoN9t4cC1v2tKCuwQ7Gfty+m6vSGIZVxeGPR5ZaA5qZOWFuSsNuEBxzTMSN
 HpIA==
X-Forwarded-Encrypted: i=1;
 AL+hErEY7kB/0cTlKOaVfBSj/GxtAoHc7US/hV6i+Md63UUtCmjQ9MIfZ7rExeEtEyLf9zwUxzPH/KEo5VAI@nongnu.org
X-Gm-Message-State: APuU4Z/XbPkLCqgcShTJXeoiQAVHWdyqbgvQKl61kdU6OkF/LSG1OLYd
 VQJdvTExnHEyTNMNZC9aCfsn6KIqY4uYDz0YJLDVoapzsU0/U6amtdLurvQ94wwzFBFfVaAa8Ap
 5QibjccMus8Q+9VqmnMdXcnHIMwFxVq6qRQPMPOTkgNT41XOyrA+7i5gHmw==
X-Gm-Gg: AZFdTZdP3WQaq3ApH0+dvX5qtXlToKmq2y2iTdxRIcX3pr3TY3PQs+Yr6vqDlANniQa
 C0Y6mXjd2UE4DmYF8sufeaIPcfUTU3Rd6OVpL44tGvYe+6oyIbM6qQ7wjx2Dx71zWmQCLtVaH8b
 58fHzAJeoRxvYSamtAvg6e2QNLrwz+/0srMMznR4L76+CDGRkt8JJ84VgGPG5YFypPL7EOKb9Fp
 nc9jccHYgWp5sxIHfmYWjisDK2pAiSL9j4B+JQtL8237g9sOcAXLHpCBy3oH7s23a8xHisBhhm9
 HCG/bodIfqRvu+8+3z2n1q/3GX6C9WGotznBCcTjZyPx13E7GlZHlYQJM0d1qtT46WF+PqKyeGM
 dxzKmtbL7+pnwPdljZ1gMCV5Sf3FkhffcnR7CvUH+t6NcUKUahSB+MVd5b7DaKpeq7dvramDUHB
 eQTkRktbtong==
X-Received: by 2002:ac8:59c3:0:b0:533:2ef6:d98a with SMTP id
 d75a77b69052e-55e9909e58bmr62488051cf.29.1797011251222; 
 Fri, 11 Dec 2026 09:47:31 -0800 (PST)
X-Received: by 2002:ac8:59c3:0:b0:533:2ef6:d98a with SMTP id
 d75a77b69052e-55e9909e58bmr62487661cf.29.1797011250607; 
 Fri, 11 Dec 2026 09:47:30 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e9a563b2csm21510621cf.7.2026.12.11.09.47.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:47:29 -0800 (PST)
Message-ID: <625a164d-a4dd-463e-b846-5145dc1fd5cc@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:47:27 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: Keep delegated STIP visible in sip under
 Sstc
To: Mingjie Zhu <zhumingjie.123@picoheart.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Yang Shen <shenyang.young@picoheart.com>,
 Ziang Wang <wangziang.ok@picoheart.com>
References: <20261125035601.51127-1-zhumingjie.123@picoheart.com>
 <20261204033515.60286-1-zhumingjie.123@picoheart.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261204033515.60286-1-zhumingjie.123@picoheart.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: EmTqHfdu1WFHRLSU_oB354FPPRBm9VVG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfXzgIi2bD2KOcR
 MprfJ4M4zGQ+8CJM2AOJPaRlRGF0MP1BrVyi516rW54mGs39ywTEvyWPFy9jxAfw/faU+AV4aEO
 rrutv8dZ5ch4qZ0DlUufpdBRrJbs3GugLrFCIxPVX2MS46rT+4sJqS5qoGS3F+1vXBb46JYNSBG
 x6YD8fvi/JAKuTnr7dziXCsHFFYsCW6B2pY7mZRryo++aYdiIi1XCGNdWvCr4V64LNfH3SipjH+
 jOSJ89Tx22Gxm11lwRIjo5qsmWQ7yt/L2L7nTBv1zJE0roeCogERj30imTf7v8vwWYnSlwPD8e9
 SiL3GRN7GuzglUW+DFAiNSOqonc+v/iZFwooInEhJMUNPJcRD8kuUD0lTpEzuZ+bbZ6NuEWBps8
 9AznJyjpRpB9DAAgopA++EikI0fmCepL3OolTiVKuzJsaw2zS5pqLpWudj0V5NS+T3DYLPjQp9z
 htt5vRbEafdM4hgNFgg==
X-Proofpoint-GUID: EmTqHfdu1WFHRLSU_oB354FPPRBm9VVG
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c3734 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=TxhyHGSeAAAA:8 a=EUspDBNiAAAA:8 a=lo8EsU9NFGEovOhPBUIA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=VRTRSrWG77IPp_BSX07q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfXxg1lj8nlwfA/
 CVu14Y+3tH8d3WorLJ2+f68WISCvMcr9YwSgaPz4CPE8U5btiXULMOlmQnm1b+Bze5dDg7sO/Ev
 g1PLptwXaY46/P9mhUgREGa3UzwiVSQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/2026 12:35 AM, Mingjie Zhu wrote:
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
> Signed-off-by: Yang Shen <shenyang.young@picoheart.com>
> Signed-off-by: Ziang Wang <wangziang.ok@picoheart.com>
> Signed-off-by: Mingjie Zhu <zhumingjie.123@picoheart.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

> Changes in v2:
> - Rebase onto Alistair Francis' riscv-to-apply.next branch. The
>    rmw_mip64() VSTIP/hvip change from v1 is already covered by the
>    queued changes there, so this version only keeps the rmw_mvip64()
>    fix that keeps a delegated STIP visible in the sip view.
> 
>   target/riscv/tcg/csr.c | 7 +++++--
>   1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index b4288b5576..cb514c8f47 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -4232,9 +4232,12 @@ static RISCVException rmw_mvip64(CPURISCVState *env, int csrno,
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


