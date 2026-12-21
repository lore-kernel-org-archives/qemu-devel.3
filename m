Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2783606A685
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k9yaM3V1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DN1YReuu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfij8-0007Hr-I4; Mon, 21 Dec 2026 14:07:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xfij6-0007HX-Rb
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 14:07:16 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xfij5-0002Ps-1N
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 14:07:16 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFQexX937436
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 19:07:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 13A/aX8U4lMqN8ctN1AEZ5VX/vt5oEswUAsA3fHsGrI=; b=k9yaM3V1NyBpGseA
 wvsgcJQBPFDnHA2kqVPIiEWrDjjeXlajkRip8WbxBysQB0Bgoq1s5rxrOraMADEd
 kZvZRmgs4Z2gwh70U2pLwxaBYPNTTNc9QlsD8dgeZtN0d68xSyKwcFxiJ8qV9Vbd
 q/83n6wYFXRnZ7r+wYmZlZFsXIkcBYfW8dNw1CPDbU3qvzS3nrdaHixEk7f9sACQ
 TTljhei4CmYN9ix9gsEKoVo1ItOxoOhYYOA3xeJP0dFG2ITbCnVlonRQB+PPieNs
 Mx4UkFJm3SUgmVGx21yv4n4tpNNAaDc6Y0+/EiIDLgLiF6DoDefFNeTeExlDCO0r
 rToqWA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3ge9mme-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 19:07:13 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso47362eec.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797880032; x=1798484832; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=13A/aX8U4lMqN8ctN1AEZ5VX/vt5oEswUAsA3fHsGrI=;
 b=DN1YReuuxF3ETzgouiseWEj65fiDblKWRc2+fWkSOorawl6Z4LJkwD+MWo5JI3sRsR
 L6EUPQse7pJsbKd208O/f98o+GHsqCWxHj6A3gopNKWBhIQlWGF/KIEzskAV4EyBXu9q
 KFSs/SkohtGIPoA2hx5ctNgMg2wx3o9EnfQmdXe028ORUkCFUkYwQIy0ig8sLE4OYUEk
 sHItiXJI6mlG2mtgkyWmZK0KlZPhyzlXHrdKL6+qcTgTurl/HiKVBoesGoPImv9lWGZc
 Uqp6ztxAmg/Odt75wTfq2J2m//Uzu0tnfY3AtHocyGlEmuOgb5MHECeXEJkUE+SJ5OvS
 2Kcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797880032; x=1798484832;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=13A/aX8U4lMqN8ctN1AEZ5VX/vt5oEswUAsA3fHsGrI=;
 b=X+DHRA9qyFrjKYh/xQIQg7bnc5fsmeLdaFFpcHyOlbA/Pc6K4/sCyHcctoIKgb1EvK
 pCDxoawXVDqnHtse+LrFFEsUiSCSujDwNqvkG7f+qIFA9fs1tPRB4ect4bCjIo8KOv2d
 h2o2gaTv6XldWe73HJqWjKl8Hh4F63y9sTys65hHjzxdvEdxMNu0Hr5ixuUXPujbreix
 +9MpGPaTSK+wvNUGBgvERtnmvduS/ZZSsGCDhAcT7jzhBVE7xq6/AtmgG3CY8ca6X1hg
 et5dHvNwVX/YXIdwMnfVsz6ZiBHNKUuHSOJoap/isqmEfbgkjaMaIQeV0EgVs5Qpt+TF
 LQdg==
X-Forwarded-Encrypted: i=1;
 AL+hErFeUaXxgwMK6YvVl1NJY7Xveb//Oxup/urIvTfV6urhVaPmltgH53Ja5EVY9LCghqIVUPknHUly14k7@nongnu.org
X-Gm-Message-State: AB4q+uHULAU+aIitv7ikmP5Q9B80VQtfa654ZF1reEEQpj7XSaN2hHhW
 i719xuIWHqsSScbXUDyRSGDSpbLBtxAp5RgA/bxPN4TVqQBir0JjbPeSJLeKWYwyzl4Jh4UgPAM
 8CYEkxOkOQA0apLPrzdmnTFyVfk6RolLAMi6aUsvr2qq6baB7pYjWKLxapA==
X-Gm-Gg: AZFdTZcH6oJELeDFMocjKSnLxhk5FkKLa+7DIfMEkx057qZeSKy2tUdgRXNLPS90Dfx
 sjEhK6GcMhOD/TSr8NiDNH1Lbpzto9j9Ol3ASM1lojGTBkz28azszUsMF2rpO1lK+PHc7JsUA06
 +d3l56+Fxl3kTFBHsR5+Ze8FZF0wmOsiioOpGrdRl9MwU3x+4raW/wNndEfL0bNuTeb2I8tOiS6
 lEGJzOoalwe7fSQ1zUQ/r1gge0dWE7z0MGzB9X/18DXv5Z0K94Z7V0NRIPDZrlFhJJE38bWjEWY
 ImKrnzauLic4EyIvX+suT5oNVtJyjd/AA1FzA/akuC6c+nVz8ylpn/40fmYdDQq4b5osZgUFZX+
 jv/Ucsw9VyX7X05DYPaCN691LzJgTDz3uk/AlS6o0aIGExGt1QFGH5QvKSlptyg0OF/jlX6mKWr
 z/PW9bClpplpo=
X-Received: by 2002:a05:7300:4307:b0:38a:c0ac:7432 with SMTP id
 5a478bee46e88-38ac0ac7606mr5113386eec.19.1797880031940; 
 Mon, 21 Dec 2026 11:07:11 -0800 (PST)
X-Received: by 2002:a05:7300:4307:b0:38a:c0ac:7432 with SMTP id
 5a478bee46e88-38ac0ac7606mr5113334eec.19.1797880031336; 
 Mon, 21 Dec 2026 11:07:11 -0800 (PST)
Received: from localhost ([84.67.163.104]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a300527sm28580281eec.6.2026.12.21.11.07.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 11:07:11 -0800 (PST)
Date: Mon, 21 Dec 2026 11:07:02 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>
Subject: Re: [PATCH v3 25/31] hw/arm/mpam: Emulate MBWU bandwidth monitoring
Message-ID: <20261221110702.00000915@oss.qualcomm.com>
In-Reply-To: <20261216072917.1129052-26-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-26-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: B7uudkV3oyA6HwKLYW1254D7C6qtzo-s
X-Proofpoint-GUID: B7uudkV3oyA6HwKLYW1254D7C6qtzo-s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0NCBTYWx0ZWRfX8uIc+8AHNklM
 Owwky6U0ySkYNqh5MEkuwDSDwGcQnKd8+Y1aXSJHy7IiOZOmFZsZ1iN7Xh7R295ywv/6Gbbdur3
 fzsv42uq5ACgfI2aNOBr6bGakMozmbsXts4uNIZIWnemZMY0W8T5FSM0xCeUdK8j/UYvVAryvHO
 db6aijI1+H3eEd0a8y4NNujWp2jCGnJeVcl8NHrmIGAnJw3g9Bc/EAuaq2EumyyYa+WLs7I6Zp4
 A6Q8jynfPChCiRGFY8BmCTwI0WuSdJqZBZkBbcijmlfdzZHn8KNV6h66OMHrl3nxfAXtO/fRD4v
 ojRAy9kt6ECjn52GhaxdmZu4/4VIjyp9GYl5bdlXkZIQ2vPeXCXfkoRkStPwWxGz228RNUwYKHY
 EMmyfcClMeTTpgdO5kZqf9mPrNmMk2jndv8+SoixdyCsC8VLC8hEsK5AcqMMWoX1amBYXuj4BLv
 2SZdVADV3UEBnu+8tpw==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2978e1 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=dUrjJ/DJsSuunfmKqw4J+A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=PI7l63qUtJGNnN9QJ38A:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0NCBTYWx0ZWRfX2jJpvTypQY8x
 1fq5HpSGDffRG3mMKk/rmB3VAFFbuu806ctHU2WAXOKdYXbHyCIwKwVCTs0nM8lMNL45DH0cUFE
 qUaOiL+rdfPmyYrftiLwI7AyG3oDVTU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210044
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 15:29:11 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Add the monitor infrastructure: MSMON_CFG_MON_SEL selection, the
> monitoring-config registers (FLT/CTL) and MSMON_MBWU(_L), driven by
> QEMU_CLOCK_VIRTUAL so the counter tracks the configured bandwidth
> control (MBW_MAX / PBM via the linked memory-side MSC).
> 
> MSMON_MBWU.VALUE is bits [30:0] (bit 31 is NRDY, never set here) and
> MSMON_MBWU_L.VALUE is 44 bits when LWD == 0 and 63 bits when LWD == 1;
> each overflow latches its own CTL bit (OFLOW_STATUS / OFLOW_STATUS_L)
> at the next wrap boundary, so clearing the status does not re-latch
> until the counter wraps again.  OFLOW_FRZ freezes the value, and the
> OFLOW_INTR_L enable for the long view is defined here.
> MPAMF_MSMON_IDR.HAS_OFLOW_SR is advertised and backed by the read-only
> MSMON_OFLOW_SR summary.  The capture registers and CTL capture bits are
> not implemented (HAS_CAPTURE == 0) and read/write as reserved
> locations; HAS_RWBW is not advertised either, so MBWU_FLT only stores
> PARTID and PMG.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> ---

Change log seems to have gotten lost for this one.

I guess it was just the thing I called out on that my tests had
thrown up on v2.

> +/*
> + * Fraction of full bandwidth for one PARTID.  Only features the MSC
> + * advertises are used: PBM grants bandwidth, MBW_MAX caps it when
> + * HARDLIM is set, and the more restrictive wins.  With neither
> + * implemented the PARTID gets full bandwidth.
> + */
> +static void mpam_mbw_fraction(Mpamf *mf, MpamfPerNrwId *cfg,
> +                              uint64_t *num, uint64_t *den)
> +{
> +    uint32_t max = cfg->cfg_mbw_max & R_MPAMCFG_MBW_MAX_MAX_MASK;
> +
> +    *num = *den = UINT16_MAX;
> +
> +    if (FIELD_EX32(mf->mbw_idr, MPAMF_MBW_IDR, HAS_PBM)) {
This is what I was asking for on v2, so lgtm.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> +        *num = ctpop32(cfg->cfg_mbw_pbm[0] & MAKE_64BIT_MASK(0, MPAM_MBW_PART));
> +        *den = MPAM_MBW_PART;
> +    }
> +
> +    if (FIELD_EX32(mf->mbw_idr, MPAMF_MBW_IDR, HAS_MAX) &&
> +        FIELD_EX32(cfg->cfg_mbw_max, MPAMCFG_MBW_MAX, HARDLIM) &&
> +        max * *den < *num * UINT16_MAX) {
> +        *num = max;
> +        *den = UINT16_MAX;
> +    }
> +}


