Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA61606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nijBkf0X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BploSN5d
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbKch-0006tB-UL; Wed, 09 Dec 2026 11:34:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbKcb-0006s5-Oa
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 11:34:25 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbKcZ-0004Jh-0T
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 11:34:25 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9FskIs1137470
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 16:34:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 9cW+c6XWCCy/LvRYMkc8TtUAa7dJvW7aLJDNsysOOIA=; b=nijBkf0X1I0sHhbi
 qqc7gxjlobsA3+qHvWnMeAwHWThKxHopUqz9+zgaWMhPTOZ/48VSpWybxPBvQKlw
 6DjCLPQVg5aIjnemNIaoJ58QkNUCZ+MgiYyeSYz+A9rjobrAYiE+IvzGSI9a7wyP
 VJuUtBFYvuxw5W1sVWH0kybHJPvgru3jB5rkvFH7IlzOYILecsCr5peEWSBcU9OE
 Ipj3yPIhgq2U7qL5QV6tbqIgCK/+WWNhhRNfvGdIiqnQM/zw30msTKQfcHF31U8R
 iEw8Cw1MyuGveKO0nx9tXZ2zwSUzZmJsbAiVLhH7VUrwsQsImIrlZcDmLD/eg+K0
 d1RsWA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mr8hj8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 16:34:20 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-33713e5e6daso1801786eec.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 08:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796834059; x=1797438859; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=9cW+c6XWCCy/LvRYMkc8TtUAa7dJvW7aLJDNsysOOIA=;
 b=BploSN5douIxz0i1WC9TpN2yM9FZGC9xtlQ2kSAkaTOV4AT6UQKbtaqmA3C7XlzlvA
 LF2sC4ni2b83mPxQuMrSDatrHkH0y5dvuhY0eml3yXPsuhBXmCaREIWwoxjGxZJfthx0
 af714182Abl43vRNZh03fXaY39Q93w2rU9D2vPHHCKeFi2vN5VAIv9jjn+se24lHCRCP
 +v8t+TvovXT+smkoSRMdK6bQdCmv20uV00cDCzt9s96JXWf1CMW2bykpf9ZlhTebxm/a
 VHP42c0knKeGpVBt5F6wc6F7jCgA7kCHNVdmGQM6TA7HcBzUUwSD4m9e5sJWup4p7FKu
 RZQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796834059; x=1797438859;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9cW+c6XWCCy/LvRYMkc8TtUAa7dJvW7aLJDNsysOOIA=;
 b=U5qKkHldGqLKvHw0QaLlZnKiyE1YXy4wfkWU8AtmUTX10Q+KVvdvINWXVqygdSjKX+
 2+flJFfolpNogw8YUFySQnCAU9tNiZoThMDD3coHoA/vfYi3x4OU3zi2AiNOAnv3tRyW
 +QFlj9WTa5oUFZlzqVjoPGvYDB6VF+rSZLfLCrqg4Xj72JrqQGEFpKYfGS37p34Utvq/
 l9hxkmiqW2kX/yriyiPKj2l0XFC/HABeT4GOfWhW3qSxAvGMqnKSsvenxhZ/XntAJbGq
 AikH+YWDd4ItnZtAgAbj3+7lk2WBI7x/9tNGz2hzryViNvUeqqQHRX5fJp+tzuXa0iYG
 jasA==
X-Forwarded-Encrypted: i=1;
 AL+hErEM9jGP5gZfBJXOPXmtnNwKxdP+LNjfTqw/of9WxXkwLlVS3TB/5aS0Vk6mMkYDGkcC7NR/XbDE+BNM@nongnu.org
X-Gm-Message-State: AB4q+uHtM++ABxwnrjtSNf/Qw0iQjEi1yF9Z5nt9VA3QaXbBvb0BHxlj
 QAeXVti4ktvZiMY2FG8ZTSjNeStjtfVTESgCoPYtleDNDlDNZAopbFhqM4IhQ9CJv9ltriT8geD
 9NQMtW6FuSDDQX7aswSOiJUSn05rP1wrN6elxX/xVu7DpuvCSPR6J/cInMA==
X-Gm-Gg: AZFdTZfeiknin3zmkI0m/Aj41G4WfLSvi69V+LK7vLlRwaZvwrrCSQTeRIigMsK+/Nh
 FswJE8SZs+WUvk5XY2pXbZqo+u1wzWLUqXbbEl3qQvqSk/FDbHIqeO10DpIN1vRmPswGqoMv5oM
 XDY9COL5dXwChStJmQkP7kuIFIU2Dt6bx3nXPps5rSgnms6dknwYvqgbSipIekCENApyvsGEAoA
 dgsX+sYBXBWFFj1X1oQK5ezxnbjlpkxwY0Ndi+HuF2YgSQDJTN+i906hXoAkmLxSvDUnxWV1pwg
 zR6Z7O/aXCinqRAvS53/pVoA2IwVTIR0eCG+/w2AO263kotTbkh+tHgl38O0WOrQZ4RZFot3Dti
 gnOjEYZmTZnuLRNsyZpz2hdx68tQNOaro59SYHS5WCYeKnj5Ofc/9AILzC3/Y5Jgl/qwrEYat
X-Received: by 2002:a05:7301:1602:b0:375:7be3:1bbd with SMTP id
 5a478bee46e88-389bc5fcb22mr2962126eec.23.1796834059190; 
 Wed, 09 Dec 2026 08:34:19 -0800 (PST)
X-Received: by 2002:a05:7301:1602:b0:375:7be3:1bbd with SMTP id
 5a478bee46e88-389bc5fcb22mr2962094eec.23.1796834058562; 
 Wed, 09 Dec 2026 08:34:18 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befc5d03sm9384159eec.25.2026.12.09.08.34.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:34:18 -0800 (PST)
Date: Wed, 9 Dec 2026 08:34:14 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 18/29] hw/arm/mpam: Implement PARTID narrowing
Message-ID: <20261209083414.00004d29@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-19-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-19-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: MuO0ArM7Pbg-wMAUNiuMIWSRDs2JT5Nc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX22d/oKP3OyQs
 YGQY4EPz/wUloM8Ugtk/E8zp987dmQyHh/Jywd1c6376W8X3qnhbIymB27cQhNdo7XF0NiuJrX9
 RdkzQAdqzKjob+fus8mhaB1MXtr5avc=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b19830c cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=jgLHWdvdctox675nF0YA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: MuO0ArM7Pbg-wMAUNiuMIWSRDs2JT5Nc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX4eISHqLb/gZc
 cfiEBQThekWXYjyaGEHKh59BVxaqFCGTHIzHsYGPG6y8KoGlby1wVTW2luvcieHqmMLaiBcYVvg
 +KyD0CPcx2hML8qcA12Ay45N2QmhQ/ykdXWRFpej4ldD5ekMI6AAkmhHq+2Xz8LZCaipPJ7thrk
 Jll4SfPdjqGcY/HhdENe4CiR9truSdKCyxITh15d5T5PB9HBpzbqzgEGI6i8wYkiC0gPPx07M0y
 TKLnRxIIhq293KofhtZ22cjEeB1/L8frCfhZRMtbwzC/EFEs7+Mubkc0WPdczs+gocRa3On0T3e
 eLoKEN19rBa3PMKwEjdiWE+6aHJzv9iSLrhc6X0gRWLndHL2d8dKbUyG/V2L/QVBYAhxt8y7mAV
 2nCZrOTFi2QKHEBjPkSJ5pnY+t3uwse1dBK51qiOVEmRwa8RAczSU6bt9FI1hkPHxOo73UYSKT/
 cmOTnScZSg1vLCffgyA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090061
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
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
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:58:02 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> The MPAMCFG_INTPARTID register (0x600) has been defined but not yet
> handled, so software could not program the request PARTID to internal
> PARTID
> mapping that PARTID narrowing is based on. Add read/write support:
> 
> - Writing MPAMCFG_INTPARTID stores the mapping for the request PARTID
>   selected by MPAMCFG_PART_SEL; reads return the stored mapping.
> - At reset, initialise the map to partid % num_int_partid so the
>   indirection is always in range before software programs it.
>   MBW_MAX also resets
>   to 0xffff (full bandwidth) for every internal PARTID, matching
>   hardware: an unprogrammed PARTID must not read as zero bandwidth.
> - Clamp the narrowing indirection lookup to num_int_partid, and wrap
>   MPAMCFG_PART_SEL writes into the supported PARTID space (the
>   narrowed space for INTERNAL selectors) so software cannot trigger
>   out-of-bounds accesses on the emulated arrays.
> 
> Software can now exercise PARTID narrowing: several request PARTIDs
> share one internal PARTID's configuration, and the mappings can be
> re-programmed at runtime.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

I threw some more tokens at refining earlier tests and seeing what
came out.

This patch introduced an issue that arguably needs fixing earlier.
Comes down to order in which realize get called and whether a rs

There are other similar problems introduced by later patches that
will be fixed by the same change.



> ---
>  hw/arm/mpam.c | 98 ++++++++++++++++++++++++++++++++++++++++++++-------
>  1 file changed, 86 insertions(+), 12 deletions(-)


>          uint32_t wd = FIELD_EX32(mpamf->ccap_idr, MPAMF_CCAP_IDR, CMAX_WD);
> @@ -766,6 +810,36 @@ static void mpam_msc_state_init(MPAMMSCState *s)
>  
>          memset(mpamf->per_nrw_id, 0, sizeof(MpamfPerNrwId) * s->num_int_partid);
>          memset(mpamf->cfg_intpartid, 0, sizeof(uint32_t) * s->num_partid);
> +        /*
> +         * Until software programs the map, wrap each request PARTID onto an
> +         * internal PARTID so the narrowing indirection is always in range.
> +         */
> +        for (int p = 0; p < s->num_partid; p++) {
> +            mpamf->cfg_intpartid[p] = p % s->num_int_partid;
> +        }
> +        /*
> +         * per_nrw_id is indexed by INTERNAL PARTID: it has num_int_partid
> +         * entries, not num_partid.
> +         */
> +        uint32_t cmax_wd = FIELD_EX32(mpamf->ccap_idr,
> +                                      MPAMF_CCAP_IDR, CMAX_WD);

On realize this runs before the cache specific init has run that
sets CMAX_WD so we get 0 here.  The suggested fix from the llm is to
move the call of mpam_msc_state_init() from the shared parent realize
to the more specific ones we have set up the state before we use it in here. 
Might make sense to split it up into things that matter for each case +
the bits that are shared.

> +        uint32_t cmax_mask = cmax_wd ? mpam_fracwd_mask(cmax_wd) : 0;
> +
> +        for (int p = 0; p < s->num_int_partid; p++) {
> +            MpamfPerNrwId *cfg = &mpamf->per_nrw_id[p];
> +
> +            /*
> +             * IHI 0099 Table 3-8: the default PARTID must be able to
> +             * access all resources after reset.  Apply the same values
> +             * to every internal PARTID so the model is deterministic.
> +             */
> +            cfg->cfg_cpbm[0] = (uint32_t)MAKE_64BIT_MASK(0, MPAM_CACHE_PART);
> +            cfg->cfg_cmax = cmax_mask;
> +            cfg->cfg_mbw_pbm[0] = (uint32_t)MAKE_64BIT_MASK(0, MPAM_MBW_PART);
> +            /* MAX/MIN are full bandwidth; HARDLIM stays 0. */
> +            cfg->cfg_mbw_max = R_MPAMCFG_MBW_MAX_MAX_MASK;
> +            cfg->cfg_mbw_min = R_MPAMCFG_MBW_MIN_MIN_MASK;
> +        }
>      }
>  }
>  


