Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2216606A323
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nLO3lLWY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ACJyatXh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMNc-0002LB-UU; Wed, 09 Dec 2026 13:27:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbMNX-0002Jt-4e
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:26:59 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbMNV-0007e1-GE
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:26:58 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9I8Lb9513405
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 18:26:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /d6uXejjg+vEDk5PoZm1/dTKQBo8UxscO2kBb1WRuyU=; b=nLO3lLWYLfB6emPB
 n3b0obR7yC5l/S3AVne8QvRsAjT0q5wsdwhld8iqz3WLv6lX0US9Y6VCSeU84Px9
 Q37Qs1p/h6bhwjk7yKbjw924Un+ggDkz5iLRvMu5vwf6A4koouTgVGUR3qXu6iuz
 oB3oWKVbAkhBqRhiNeBK0XlxZwwqtJ/iVsEYO4j6CfqJAng1ivKyPBdXHnXhkzV8
 /e5oYDU7jGCCOAZbjYjGnWimGRhU85nq4PiZ/MLPCFfQH51vWyULnv0H3eJA4p5s
 ygK7GetufzV4pE3J5p06L8Cof7uLTtiZM7lzTMbpFVOeCV28lN6nh7Jp+3DQh9gv
 n38P+g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k031e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 18:26:55 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386c3309469so2175998eec.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796840815; x=1797445615; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/d6uXejjg+vEDk5PoZm1/dTKQBo8UxscO2kBb1WRuyU=;
 b=ACJyatXhSH0SEd0NwMGw5F496FA98eZAZJ3MG8FiqypklYlGnAaUVJrDqdHf+rANAC
 5ZXSFpFSaZz84DRxrGL9frhBOy94lw4IccQe3fsAjgs8ATZhvHlRDpsRStdZbngca7KO
 95Tugzq6EaW5aYXT2eGKvJAUkpDYobPBZ7r5mXU1ArGDXO1k5wTfrC8qvIiKjJsUZjH2
 SL5LP4XXLIJlRjUoOf6AHezlJF3HMz1ye+aFkHl91gC9Krv0sa04Wucz8EyEUSp+sHOl
 mfc1QdBtXw0Ga5c1GWDtiIbmpG0u7JoplscB6N6g4Ajsd1zHgl4O43FUl4jbuHfXwtDL
 oTqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840815; x=1797445615;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/d6uXejjg+vEDk5PoZm1/dTKQBo8UxscO2kBb1WRuyU=;
 b=B8e7INwryhClnEDCFWhQLpLCsdCan0TOG7nXfR5Bl9gjuDL718i298COb5B/ZSghfG
 M6kqzAA4HQbBw8EDCvtce6h45El6YVlcoo5lrR0WAc8qviUDA7Zu69gnIEg/MXBiwLPG
 XVg7MzN1emgKwmvze0ZDdmH9vKmtV7PEghjyCbkvaQBM7c9lzw4Vg8ug/kxu5poKpGs4
 RLil47Cu0VkkPYR5h0tnvUy2JRlONrQBV/+lr6Ut7h2DLhoMrcZF8lBCn4G38KDx95p3
 WgxDoljR01JEs4E3QiIRnFbSY8Q18I6WiM1MlhXweEjGDEbKIsR48+b2q1g2VQNN84gd
 Yymg==
X-Forwarded-Encrypted: i=1;
 AL+hErEJZVtp8RsqGsYwmSpKZTJ5/WiG+HgSqRNF/f8PlPTNXekIOawDSX/bO8qxGqRcHjJH7tLt0mbokweN@nongnu.org
X-Gm-Message-State: APuU4Z/Tvii/B0IctFRHm7m2MjB3KZEy9+zWh4CcrZF+eltTAyaHSmKG
 q5CT/LqAn3Wf4Ag+f246f7pEOfiLbns//2rGRk8q3x9xEnD2UDveH0fy8l4x3v4y9RpWO2eebqA
 WIOHNlG02VUZ9J2O4iMnYHHW5/aidKkUQmRGCUqYhgjlj6ceI9ntTbtnsUg==
X-Gm-Gg: AZFdTZdB/fTZZkbh2wRTzWPNIGNPvKVpbIOd+Meeel2wnAkuQY3eJfd/Uzq5pZoQ04k
 GJV9zqbIiCgi+NhviAeXqUKQ0DV7tATcOqM3muYgVciyhuczA0QRwLoKvLgbjaC92wQ6Mw4dotL
 UqgnLmyEq0QV5Yp7k22wFNi1OEVYCTxCsdiJyf0oF4bikYRFrldEx+ch1dfQQG/nXWYK+jcxxfJ
 /1Iur/PcuEXvrDWaGotp0fn1MdjRfjGqmYWW2JXD0QrEWy4c8+PWX3EE4fRgENOman2NevS+LWq
 ND7wNDVn2tJ4QX5gH+YAQYre6z6No2y64qBWU1oM3cJje1ZQcQMwTCRFj6e3VkuOHJTWgI+r+jG
 UEx2xcnR0yo9Nku6kRIAiW2VwKmwxINJjpXxDCppRqeJ+Hw1yvriZMOgt4Fk+Git3RE9P+wXq
X-Received: by 2002:a05:701b:4292:10b0:143:26cf:8615 with SMTP id
 a92af1059eb24-1b5fe8a67edmr2811695c88.25.1796840814553; 
 Wed, 09 Dec 2026 10:26:54 -0800 (PST)
X-Received: by 2002:a05:701b:4292:10b0:143:26cf:8615 with SMTP id
 a92af1059eb24-1b5fe8a67edmr2811654c88.25.1796840813937; 
 Wed, 09 Dec 2026 10:26:53 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5fe5a16ccsm11123991c88.2.2026.12.09.10.26.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:26:53 -0800 (PST)
Date: Wed, 9 Dec 2026 10:26:50 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 27/29] hw/arm/mpam: Drive the error and overflow
 interrupt outputs
Message-ID: <20261209102650.00007492@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-28-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-28-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 1d5gfu6ofSgNxAqajrEa3IVoIOhYeH3B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfX5eOg73VGlRBr
 msMTWmTKStKwxJYdoXPj5RWyIdIIGmNIT7herdThUTafMjVxcaUiJf7PP1K2bG0CHcw8R/JYQqr
 ez7scbjCfK/ARfgxgsXfuJZouuA3Go4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfX54uiFZLuw8rs
 JGQMboiHLiwpQhBsN0yTQeNvE3FhPb76WkiZKpY86lQvQdcVD3D6xqzzNOy1ciPm+AXdT2J1ZtT
 /K/rWcghR6onJQ3k0TSTjxZ/WD9I3mncaZ33QJZz4/d2zddB+wNcXoBHwpI6RTyWny6kbSME4Ov
 SyxWex78eNQGskztW4itM3glGYUsT9KtVEEK1q7fGQBf93i1fH9nC00fY4pZRJf1LeyvrkYHoMw
 IY12r+L5M7R5tos2R8GfHElyij1Zd7R1QK5ta/Q/C6qKq2Qd4j08llIalVt+gAoE4O2TRIg5cNY
 Lzqku0Oc3IH64mqX12BiAc7I8GHJmgMrZpn6Im0iL3ijZ/EV2Up0WWIVx4hfKV7vEwaPO3qdV8C
 eTP0NMhQHnn1btp7t6P+gyBiwiJ2fi94vRz0LawdNg+i3yWjJxIAcX51suMGUmyaqgIF9Q9yKQb
 6MCy0BbhJLHeG1cFqjw==
X-Proofpoint-ORIG-GUID: 1d5gfu6ofSgNxAqajrEa3IVoIOhYeH3B
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b199d6f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=yGQjDxBGIBd21VwP0YAA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090069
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
	USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:58:11 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Give the two sysbus irq outputs their IHI 0099 level semantics: the
> error line is active while MPAMF_ESR.ERR_CODE is non-zero and
> MPAMF_ECR.INTEN is set (8.2), deasserted by writing ERRCODE zero;
> the overflow line is signalled while any MBWU monitor has latched
> OFLOW_STATUS with OFLOW_INTR, or OFLOW_STATUS_L with OFLOW_INTR_L,
> set (8.3), deasserted by the write-zero-to-clear of every overflowed
> monitor.  Each wrap latches the corresponding status bit until
> software clears it; device reset deasserts both lines.
> 
> The MBWU counters advance on register access.  A per-MSC virtual
> timer also advances the enabled monitors on a 1 ms tick, so the
> status latches and the overflow line asserts at the bandwidth-implied
> time even if the guest never reads the counter.  The timer only runs
> while at least one monitor is enabled, and the enable transition
> refreshes t0 so the disabled interval is not charged.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

