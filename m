Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898D0606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GMNqCysc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPR3F0D7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbM7y-0000S3-4W; Wed, 09 Dec 2026 13:10:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbM7o-0000Qe-PD
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:10:48 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbM7i-0006Kw-Pm
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:10:40 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9FsvCt2119027
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 18:10:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1Ir2VGvfllHUegmDcJDJ+bd0RkyH96y/xs/etaEgyPk=; b=GMNqCyscxUUG3K3r
 jwkVpIhhkREGfcM8BS9vvBvWciG474cNhrJVS5l9OZ1ltzdWrkVsCPl2eDaB+25n
 S1PNk3n/zC/1NdS/IDnG+E92TXYK2HcqY7p2ehI9tMaSxkS+sy4LVsce1IS1DCfe
 GyjpvJvIJWVbZth6yMFduZB89OmXq4+ACJxwRmpZGt5Iwxmr3D41e83XRGo+bYYR
 ++liFASLeOZih/y86JU/sCYcFLhW4uWylI4PKqzzQ0cH+mRCkblJd8ttIHbHRKN8
 gPRB8tVG5W6R4J5pjRlX9G0+PbWB9fC//mQoob7I6byy2l4UHdbSk2Fj44coTZCO
 MS0bLg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8muh2t8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 18:10:36 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b421417c3cso1164644a91.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:10:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796839836; x=1797444636; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1Ir2VGvfllHUegmDcJDJ+bd0RkyH96y/xs/etaEgyPk=;
 b=QPR3F0D7oGyORqFv9ki9EhUY+vR1s8zhsdBszO+z5zgHDqm/ymVUqIWA2n+O1M1bFn
 0kYIF6vo0mdgCS46y5LM7ZO6M1pTkdXWPaUZGsBAi5l7CqRMe+PQsp33XTaF+F4nyz6W
 4q82UOTlAMDFfHrV0PuRhk7xAFCQ1AvHDTr+e7dfCr6MTKLgv6C6PC06TTS36xbH90Tm
 BPykUroB9OtqyRhmuveb30dqPisQ2PfVptDC31LCXGZhrub5d74ZyGvaRLJqzujnIVKN
 iHcKx0YAodk2+wHbutQ8O81Otv7uURMlOO0660KbHLWjq4E6hBXEjZscIfAI2x6rHfgv
 5PmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796839836; x=1797444636;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1Ir2VGvfllHUegmDcJDJ+bd0RkyH96y/xs/etaEgyPk=;
 b=RR5Av85U9JaEPvko7qrabnbFqgLFIohf/P6jKhbz6SU6G5tO9CIRHt0HiCeTdTY6zj
 CIAsvWOf+Kcwq43/ZY9QVrahkSq2sA3oa3h2jTeygSRC1QuAne2g+pc+x3C4JxtPRAEe
 oZwHQRLiYeJeEw1+xNNzavxKueUsB+tagVgWpf3o8bH9A7k2wF0Gb7n4KBGck6v/NAzR
 S45FlYOVu6selx2qtvFWNmQUNbRLdnSF5xO/cC31F+xpjEvOFMPvP2FKEY3GaQ8gp5/A
 cTrTPXsvnkWAhL3MQkD/vjUKFrpE8bdiTpjxEBLJozo3RXxqMwrgOyQr95AfxQe3DJ3V
 5Lew==
X-Forwarded-Encrypted: i=1;
 AL+hErGOqXrQM9IpXOdZ8lHZthhUzAZM6Q/2SRDrygvpWfbYC6dKJ2xx46MDpRuF+EjGfu9a9zekq2b/FMya@nongnu.org
X-Gm-Message-State: AB4q+uGEsrVyIqU64z+h0qimuS65RnVw9xBlLYgeWUJLtkT95Mdu8/Db
 q8ItZghDWX20LfaHqLtQg7AlFokyC9dOAtm9jvu5g0KEZO5huhd8HCy3312zCtgEuy+grqxmEQH
 iFRaYT7i5nOQLIOTyYWxfbvlFS7hcAmNp/zU9wc4LAZD+PYbVOyyP3XzQaA==
X-Gm-Gg: AZFdTZdJPr5xuzANDdnbnnbIoMzNuC2dfIVXy/lOVJFSN/zmnf8dkoH+qJUwNiDirer
 gLgx96abCWAt74xz0v6gzyfWUpBPc6DPC45BtoeTTDRs0krOGEkP59FCo+BmI06zYF7Gg1XKSfn
 FWeWGwHHz+ebREARA/z2Q5SKne7sTH0bFg8lhYRjjL8BncYY5xJSOa4Kluq5WFxEI83U+y6OmM5
 PezyGJ7OyROKMRlDGks3AebYhP6y8zJ3LbNYgDxX84U7g8lbFdi9iVnV3xqIoDP5cac8u4kqNXa
 ymv3BHADG9isCv+uG4xWOlY/mnQfEqw53mCzZimxzmWjdAuB49aj46EwDyMTuQRTnFavMlJIWd6
 FmuQeJ//sBZQZxw8FYu1whLm9AZAjTNmwST0aiq++3Zb870z3q6Kbso9pGEap5APzW2pCQMe3
X-Received: by 2002:a17:90a:1208:b0:3ab:de4:7fa5 with SMTP id
 98e67ed59e1d1-3b86f3873e9mr2798081a91.56.1796839835906; 
 Wed, 09 Dec 2026 10:10:35 -0800 (PST)
X-Received: by 2002:a17:90a:1208:b0:3ab:de4:7fa5 with SMTP id
 98e67ed59e1d1-3b86f3873e9mr2798045a91.56.1796839835375; 
 Wed, 09 Dec 2026 10:10:35 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89ce38e68sm368701a91.0.2026.12.09.10.10.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:10:35 -0800 (PST)
Date: Wed, 9 Dec 2026 10:10:30 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 22/29] hw/acpi: Add the MPAM ACPI table
Message-ID: <20261209101030.00000921@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-23-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-23-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b19999c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=i0EeH86SAAAA:8 a=0OtKieSldoatC9SYcNAA:9 a=CjuIK1q_8ugA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: mMib3WTsH_ANq-PhlPKiZ00YRjGcv5ht
X-Proofpoint-ORIG-GUID: mMib3WTsH_ANq-PhlPKiZ00YRjGcv5ht
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfX0wpc2WzuLVvu
 jhKcZdLotnMZhvZZXvIXcOQEIWSLIjdl5S2EF8+JiyE0FH3EyG6kmPomEWyuAvqJZ0mArip7+dy
 itylb7xfxne3XM1V6Dc2dquTpY7/IzA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfX7ZYtDRn86C34
 /MhHtDrFvIwxnpnRViEkm2LyEx9ts5h7nQSDV+bIUbqpa7yGx46Mw+ZHLXLqyUqjw01KnjgFFv1
 k4h/N4R3f+XRf86LtDacVibLLeHyV/oT6ON8ozepvpQ8OwN3MCcTMh0aJcEJ96IO8Z2SvYajlua
 P5I71gfwARza/NC97zYlvUf/ngTUZMWTDAzJl+vWotvMxqxqgQf0LGHralvQjFJ4JwK7dXlPfWI
 xXYuDxRRH8qGwZKEa0FeFi1JNpebO8AiHIP9YXtq2hhoMnRZj28An9g2+tGOeAsPatPu6W4o0zR
 Jn6ptVu70PxhEp5YE6JxTVzbpZPh+jcKGlfHd7niOAwlZ1EsJudR+3WRBBQf73Kh9KeEyVtxu1A
 DsxQ5WhKj6P/CiXFa4ylVs2yztelz9nC76gRwQ+x7OtZSRAftlJoj7oHAUgve9jBc5lRxk3WqBR
 /P8gKBSJNzl0PeeR/mQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090068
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:58:06 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> 
> Add the DEN0065 MSC node builders and assemble the table when
> vms->mpam is set.
> 
> Each node has a fixed 72-byte header plus one 24-byte resource node
> per RIS, with MAX_NRDY_USEC 100.  Interrupt entries use flags 0
> (wired, level; GSIV 0 means not present).  Memory-controller nodes
> locate their MSC by proximity domain, cache-controller nodes by PPTT
> cache id.
> 
> Walk the QOM tree for the board-created MSCs and emit each as a
> memory-controller or cache-controller node with its MMIO base, wired
> interrupt GSIVs and per-RIS locators.  Per-node instances scope their
> locator to their own NUMA node, single-MSC instances span every memory
> node, and cache nodes carry the PPTT-referencing cache id.
> 
> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
I'd like to see a bios-table-test.c entry + example tables for this.

Those tests are a bit annoying sometimes but they do catch accidental
regressions so I think we need it.

> ---
> v2:
> - Set the author to Jonathan Cameron, as the patch is split and
>   reworked from his RFC; drop his Reviewed-by accordingly.

Thanks! Hopefully they'll never find me and any follow up pain
is all yours ;)

J

