Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31319606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 17:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BTI1+0ZT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OouGVJjz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbLFJ-0002R9-B5; Wed, 09 Dec 2026 12:14:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbLFE-0002Q8-Kt
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 12:14:20 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbLFC-0007UQ-PB
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 12:14:20 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9H5s8Y2749118
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 17:14:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YFOBPXPd5QvbmeMKeKxJVBTmrpxoxLAtvnxR0DG/+Y4=; b=BTI1+0ZTv4UF/JLN
 dDGDhwQH22w3te5xQ0cQIgCeW9G4zjCLDmZfVADWgv2smCE5uz1Zvna8hXWWskhP
 VJ+iOvfXXWs247cNPbjhfpc4lbxrWPyy9drCVKwGR9ZYClsx34ea4CnOvWOoHNpE
 RtyUIVwXeRjEaSCKMKponR6g58igkHfU/r8Y9efplW0fra4uDm9KGco75SUl1Ona
 V5L+yB+jjJCmr1bPgbNmVTpSV8TDhBwlqeFWO9tLcxUho0vTiTT2RpBrVolTbbFW
 WH9AJ99FR2i+r38a+eZKnaUk6XpHacF4C4s4HATrYY9hFiDZk/yU094k9rvZHwoY
 cbsrOA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3b8169-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 17:14:16 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-cdb86c39250so632910a12.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 09:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796836456; x=1797441256; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=YFOBPXPd5QvbmeMKeKxJVBTmrpxoxLAtvnxR0DG/+Y4=;
 b=OouGVJjzXghUBrggYjgTNvuc67kgSe96sa9ppaFqpJ0fSD5KT7YRkz/E6lyuNkAfZ/
 o1toGF7skZf0i0wpHw/FBPByK5xue1mApxl/+Mg8lvFqNLB0nQIUM1Z6CwCG2qibxV8J
 iwBoQnaB4tiiUR7U447NwQF0ld/MEF4W3F9O0YaAQ85nck/BAOAfJfZm0Qesfm1hu8UX
 2hjNt9kZ1GiLQm1cRys6qwCRrZlBA9aJ/gVrvoRQYcywk/o2cnRam101FYu6uKdUwOna
 ImlwsObWna3w0ypjTMoiEs1AgW0nGhJ7qLOrKz3Q3DqwYse8/J6H+O8VbSg2mEbXbt4X
 H5VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796836456; x=1797441256;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YFOBPXPd5QvbmeMKeKxJVBTmrpxoxLAtvnxR0DG/+Y4=;
 b=o5fJo+DOqjKS/LPsg+lPwYj1APORGmk8g+nstZ65yJTM9xQWvjOAdCEb492ZOdL5A2
 FFKacsa7HlGOkec7HJ8Z4M3Ra3OCEwjnf3gZV7fJ6C2O4T2fULNJEn8tws3Dbn5NtsNy
 P8NivDjgfZVWyUDLXgMH3/SrNlA/+eWORXGoTcQk38Y3NxwI1msKnuPIyFSY49F1EUlN
 QoLGS1yw13yqS1EdGQsnGCe/Duj0XPA3E2OQPT00bDBriwbmzN5MZo8camLVmzY7JOWU
 PV8Fmpwn305orP78cy1LyQSoLNnWBoQFyDnUfUwLYv3f9iU0vZNiRMwzWhAFIIQW7BhP
 aEQg==
X-Forwarded-Encrypted: i=1;
 AL+hErEbfyLxBN5J9xfhaeYOoktn1VwoAXWiETptwPmHHe/ltW1ylp5FB6TC6w6KspqvYU2qG5SpXAAT0xRI@nongnu.org
X-Gm-Message-State: APuU4Z9sjrz7qSAqJ6oGIaNYPLnnQbgKPhR9Msc6Ldb1Dzme0Nq73OYx
 7LGrk7ju8UA2BHFDqc0IDYopvFO4af5DYfIl1NY1lAt3KZjRxcyhyRtbO3RJZfC1qzj63TO5PCv
 hTpmLyaPmWb76l7XPCYICs8fBW6q6qtjPk8t12J+82vHVCwrAyCvq/MMyhA==
X-Gm-Gg: AZFdTZdWA8nLa9p6VdhFU8neAQBpPnMHOYzZ3GU0np66FZW3rLTpvlPhKAsaNVunIpb
 V4JwtwKCcg0gdizKDSutzxZrEyRBIK1XLakxA5Hu4gSIl7OgXiMp3vytX1rCwSaBe+0AaslKjLu
 iQlqWcEFHJiR/mCek2sAaejyS7Mg4iOluhYeXisf7IeX0y8A9hGJPZ3AbS1SRwNDjEahPw6TFl2
 tSaRtNqfXTTUyUKckEWuyVooIapCjJ7963l15Z7y1TI/cafpdhnQMyPJJclR9Lc1yRPoFD7IFsD
 CrbvcRxnlM6xJG2ZFgqM2+uIzUwfVs2QFFw+8OgutEA4zSuPbOxOzjgtbHmHqcWpoGfK3p9EX4n
 5OtO1FwcOeeJST13UpuYrzvaxwnwTMvZF8mW9LfWXKkhQjzAoF5ICqSzhOSm4oRcnkq5rG9I9
X-Received: by 2002:a05:6a21:348a:b0:41b:e7cb:c300 with SMTP id
 adf61e73a8af0-41c5bbd5783mr3620566637.68.1796836456294; 
 Wed, 09 Dec 2026 09:14:16 -0800 (PST)
X-Received: by 2002:a05:6a21:348a:b0:41b:e7cb:c300 with SMTP id
 adf61e73a8af0-41c5bbd5783mr3620540637.68.1796836455837; 
 Wed, 09 Dec 2026 09:14:15 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce17474f4casm1847595a12.25.2026.12.09.09.14.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 09:14:15 -0800 (PST)
Date: Wed, 9 Dec 2026 09:14:11 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 06/29] tests/data/acpi: Update PPTT expected tables
 for revision 3
Message-ID: <20261209091411.000043c0@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-7-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-7-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NCBTYWx0ZWRfX4yWmSVbB3yry
 nq4rk9UKmVCurkPc8QVUth/mbGbzgUpAzJCWyurSFnvBE/pewStELQ0K1C25J1FEvGBZz/S+7GG
 w+OmtbUTfVcxbUDHBKus4a26WtP2FxY=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b198c68 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=QWoy-JGmzGxWAY5VKw4A:9 a=CjuIK1q_8ugA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: 1ev3az0G79Rvebu-xJQsZwOpfdS3PRMU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NCBTYWx0ZWRfX7v3k119VU8Gw
 +t+MsLHqQL+vrXZKMM0VCrUPhj9ObIEnP25G9z+HDGRy8RIS3gZb7xuB28jNzbvEYtdWNr6jtBi
 iM2lqfEozNctiqjSvEzWnOCrh/9xhcg1uoq/xYCLhPwZaQbqCmK5XrgfsSJlKlxWVE0QDysBVmM
 4OljWtmWTK8/0u42AgYQg1bWOqlmVix2cs3sX0kwJlsvarw62CvO8juNqnlb8vRTuTDZ0hrp+Hg
 5lhxejqt0Ae/1TYE7Ry+z6ZQQYIXnDUh2u7boMruME1NrAfAhxo7z6cJaVlATcuomUPE8JjJXO3
 A2E5Q/SKDMuJZ18SdmhZTO/9jbI7yJZCbYZuJH4/ToQgigla35xSh0+X4R83K7xo95htBGXmBc7
 0D+mdpBIu4u6mo6KWRD4srq4eeSCBfKgHE9Ijg22QFAvHdT48O3b/dyOrTk7+CkhsbQJKw+bagp
 iUj6545t9sNGuLhVeQw==
X-Proofpoint-ORIG-GUID: 1ev3az0G79Rvebu-xJQsZwOpfdS3PRMU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090064
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:57:50 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Regenerate the expected PPTT tables after the PPTT revision 3 and
> Cache ID changes.
> 
> The aarch64 virt PPTT.topology table moves to revision 3 and each
> cache structure grows by the 4-byte Cache ID field, so the table
> grows by 24 bytes.  The disassembled diff (abridged):
> 
>  [000h 0000   4]                    Signature : "PPTT"
> -[004h 0004   4]                 Table Length : 00000204
> -[008h 0008   1]                     Revision : 02
> -[009h 0009   1]                     Checksum : B8
> +[004h 0004   4]                 Table Length : 0000021C
> +[008h 0008   1]                     Revision : 03
> +[009h 0009   1]                     Checksum : 4D
> 
>  [04Ch 0076   1]                Subtable Type : 01 [Cache Type]
> -[04Dh 0077   1]                       Length : 18
> +[04Dh 0077   1]                       Length : 1C
>  [04Eh 0078   2]                     Reserved : 0000
> -[050h 0080   4]        Flags (decoded below) : 0000007F
> +[050h 0080   4]        Flags (decoded below) : 000000FF
>                                    Size valid : 1
>                          Number of Sets valid : 1
>                           Associativity valid : 1
>                         Allocation Type valid : 1
>                              Cache Type valid : 1
>                            Write Policy valid : 1
>                               Line Size valid : 1
>  ...
>  [062h 0098   2]                    Line Size : 0040
> 
> The other four tables (aarch64 virt PPTT and PPTT.acpihmatvirt,
> loongarch64 virt PPTT and PPTT.topology) describe no caches, so only
> the revision field and the resulting checksum change.

This looks like a dump from an old version of iasl.  We should be seeing

Cache ID : XXXXXX at the end from latest acpica-tools version

A colleague hit this same issue yesterday so I know it's there!

Other than that I'll assume these are right given the code that generates
them is fine. So with that in mind

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


