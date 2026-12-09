Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47437606A32E
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 17:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4oxhU9D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g4w4+g98
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbLqT-0004eu-9E; Wed, 09 Dec 2026 12:52:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbLqJ-0004bM-HX
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 12:52:39 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbLqH-0007U1-CY
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 12:52:39 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9GVs6D2324233
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 17:52:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 09D+ZTZnkKNF+LEcoekX/NaMVfeBhgpGxageFG4kL9c=; b=W4oxhU9DUgzRRMB1
 znu8cwgaMYggIOBOoWmaXAX9iO3wqiFcMcZX3X1486d4NcNeOyucYpShFlQRw5q3
 1PPLLWqvHlauggf8GHoppUSoaGyYvhOu2KsDPnDGLLnWvA83KcvtkBNd2Rszkmgg
 ch0GNC/fgcBncx8DWD4ySQaOHSQFAf1H2s+G9yWICL4xPvKSUoxYN8G4581wjtHE
 yM2gwmg0U+d3AVyww759aux9gyYsfGpBinDb8+UtTnrSI5xym80k0Ga0QCGxJXmR
 wBRioHV01WXmfrovx01HFyEp7RYTXv6MF7gSNv6N4tMce0s5ZeofLTPXeYpeSIxx
 bDgIMQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amjqvb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 17:52:34 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-33713e5e6daso1883473eec.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 09:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796838732; x=1797443532; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=09D+ZTZnkKNF+LEcoekX/NaMVfeBhgpGxageFG4kL9c=;
 b=g4w4+g98wUr4Y0X0nuhfe7tngwsf4vneGUECykafwazuquCmQMKKlDs5ZW9b8oJzOO
 XgUgv6jhUThoNFD8xHxLLuy6CRMnY95NFgHmnffjSUlMkcoGtVCARnc+OAdtJiKP9aaq
 xuk7AOOJIA2K1IEEiBwm5p/U2ZAGd8N+AW86SNUuDo+W+7eE/mu78xCOJLiSJFHYLv7g
 TE/MFm9LzEbT6aFNzvw5t3FtLlFjJXjR7hm+p9FVA79U8FSTRazHnsLkqF4qMYobF+QU
 Nyf6jNDakl0+vG03X2Y3mh+BbuHO7MLGyAcqdyazk6sZmU4uIGskx+L18bAJ1gJzSeLo
 99Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796838732; x=1797443532;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=09D+ZTZnkKNF+LEcoekX/NaMVfeBhgpGxageFG4kL9c=;
 b=1R14tQ3DJMyRmqWEqCFT4wz8rU00brtLZCmBla4bq7OmQgrkUGRpi0ZWhGv7wBag5l
 2QoVS36Gbd0xFISl44/SYYautnNlFp8NIT7vSqXcfZpq88ySVTNEubxsl5lOOqL2shxG
 jIJwo7jp2TlnAufm5nCtdGTEJPN6cSrE7m7NE4D1ECKS1GswzuQszcAfnSFbFgMjV6jx
 RgTiiD2AbOwRsNmlV8O3AUV68UnsYBO5qdMIe1jIoYi7HgW6L3bz+Rrjo9tK4pLufnji
 6bsJowzeC4sY2F/DMI1cNoDPC98+gUnBxuMWLfuIkae15zNOL8wXWodewYXmv+mCANJA
 7m3w==
X-Forwarded-Encrypted: i=1;
 AL+hErGmKHgn+nZtoqxCIQjWmN1dw4Wi97RmITF23KVz5zMRHGa7apcuWjjKQ6Wce2lJ2dt1H0KYhwY5HVex@nongnu.org
X-Gm-Message-State: APuU4Z8w2EqRS7JfJNlr2U5wylw40s19D75/hDnY03fY4zgdJb4jmkER
 B8oR7yhAL6eoKlvFbXx7Cw6Ty5bqgAls+Da/CnByEtLVy8iSfSl75TpGd/ZFcAWErTGWwsE2wpR
 e8SairpqLHAAz8y+q1MrDqGKVoSIC6mByjsJHA59KV3DiDlbDdMr3JY1wIQ==
X-Gm-Gg: AZFdTZfAUtxKKQe44EmDmuZO5sG9yng7iwb56Jn8Uhwm3UQYSpqx2vg90BOMjzXO3v3
 cAlUhuvElupQZlFdRQye9Z/n5v0QUX8SVRTY9MDhLWgIToWgbNfstXXp7NbNHU2cLsXdlukKzUc
 4zzNghNzYI6NwoifXYfD5R1efkDVR1EaxqRdlxsAypLriKZYdCQdq0SytPYFMUNe+SMiSVI2dd9
 /o2TZGdhThaxb9m3Bxj5Rw0C1fqNxTYBDr79yxk3V3RNBYDpByqopWuJCpNkDIwxQIBmpXmjYBg
 ORhkFd5iU9XohsiuXLGmfmfAqghd6qmv1M9ZT93ZvrNYwlgGILuVFR5D/rmcLg0E4DkbfinEZnL
 SQi/HSEJBvvbcgaBHUcoeEvocoETt5QTXBCMiVPaJkL8UDVSxucrrj7A2UtUOEmBMg/yaEw5z
X-Received: by 2002:a05:7022:b143:20b0:1b5:c472:7e83 with SMTP id
 a92af1059eb24-1b5fe8085e0mr2512598c88.11.1796838732246; 
 Wed, 09 Dec 2026 09:52:12 -0800 (PST)
X-Received: by 2002:a05:7022:b143:20b0:1b5:c472:7e83 with SMTP id
 a92af1059eb24-1b5fe8085e0mr2512576c88.11.1796838731620; 
 Wed, 09 Dec 2026 09:52:11 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5fe66c8ffsm9495893c88.6.2026.12.09.09.52.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 09:52:11 -0800 (PST)
Date: Wed, 9 Dec 2026 09:52:08 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 07/29] hw/arm/mpam: Add MPAM MSC register map
Message-ID: <20261209095208.000042b9@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-8-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-8-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: bx9FkC3mzSpJC7CiBEBLNPtYKTDGgvZV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NyBTYWx0ZWRfX7/u3AtmFbo5A
 3Z261A0NIBG3EH9Z2u6hSlNE60vBRE5xd4t2QA/z6lOQhSwq17wqlajvo146o63oPQH4kQdrZOM
 amNH+EqTjrm9ZeGKNG9oVpX2QhndA1v1CsORJvr8skKd+cYcqzPEKXZTWJUNJd8Xp1F7ikKrBmk
 nJMGEqhCLJhXDuofa7UktkviS6IL/sygTBHMI2NxsorUbi+nRfywQmGJzORPbJYllF3auBL8aP4
 yn0OsGHHLtl47bvZG6+hki2+uhZIGhFpWrjwY3+TCg9f10jkR4bkhacRnMTkZgxjENYaOaYGiRY
 3eN/gYYP9PzdH1Ba4q5nYJHLyb5DIa9cPyDqN/9YecIRu1C/+CH3r7UjrwWpS9aPIqHYRRd5ttJ
 5GFGW8bkdM7Rk5yLg9b7gsEYm99ZtSdj8nurfE/u12pmP/XEBd+naWkjvJRW1vmAfBcKZPRZhY0
 cTWRO7LNXW1091pLcWQ==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b199563 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=GaQpPoNlAAAA:8 a=i0EeH86SAAAA:8 a=T1QGqKIy6Hyzu0xceqMA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=xF5q_uoM5gZT5J3czcBi:22
X-Proofpoint-GUID: bx9FkC3mzSpJC7CiBEBLNPtYKTDGgvZV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NyBTYWx0ZWRfX7RZG3YIr+e4U
 IDdgKJVVTCaMvEFrtque/eVYpfjA9SG3OKgocrZeJtmRfEG3c3zIceDSZtcGJbZdMxDZf7ORdYZ
 5pS/kjEWpGgKJTd/j2g9plnPQq+pfl4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090067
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:57:51 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> 
> Declare the register layout of an MPAM 1.1 Memory System Component
> (IHI 0099 sections 4-6) with registerfields macros: the offsets, the
> field positions and the write masks for the fields software may
> program.  These are declarations only; the behaviour arrives with the
> patches that implement each register group.
> 
> Link: https://patchew.org/QEMU/20230808115713.2613-1-Jonathan.Cameron@huawei.com/
> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>

> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
> new file mode 100644
> index 0000000000..6899f7f9c4
> --- /dev/null
> +++ b/hw/arm/mpam.c
> @@ -0,0 +1,214 @@
> +/*
> + * MPAM emulation
> + *
> + * Copyright (c) 2023 Huawei

Seems to me that 2023-2026 is definitely valid given your extensions and
revisions since then!

> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +#include "qemu/osdep.h"
> +#include "qapi/error.h"
> +#include "qemu/log.h"

