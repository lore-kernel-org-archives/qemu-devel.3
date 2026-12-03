Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA7D606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jt5RCamp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VhBbQfrI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAiJ-00086j-4E; Thu, 03 Dec 2026 12:35:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhO-0007xU-R8
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:34:32 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhL-0005qn-T9
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:34:26 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmMLA1101112
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 17:34:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=plg1LPPZ+aO
 kskdKFOc8fJPQ4e8qjplLm5ajfZm9STs=; b=Jt5RCampa5DbAafr6FttJD1CFHC
 XCzoYklKdukEn94CbuV8wOKxJpVadwhwTefCPzzmtLm6/1LZLaJthaNmye4wsLG/
 dCCi6r90zL+ppJeg50G2xbTHtR+ewXwMZR2vmAmrX22LlHrxuiRrGVcaSDH3YcVW
 olUHMSYIk8vOUkzbbiYXFgzYqoAYY+Lh49bSjPoQHZQ1qq6pvDKBTxvtkOx9vBJ0
 KYoZBPM5P+1dqSYMtOVVUcRBli+STcwpCLezMZ2BWjUtd5wcvmW1NyA6fZ3yw/Gs
 TgEpmIjtK6/hD0wuSqsFJiWa2vLUH2R/RoA9fWjP+soWTBoQYkYIAgCYPQA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqk094-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 17:34:21 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-3846d5f54c1so15865275eec.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 09:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796319261; x=1796924061; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=plg1LPPZ+aOkskdKFOc8fJPQ4e8qjplLm5ajfZm9STs=;
 b=VhBbQfrI7BJNTE6G6gKchPkP2262gWHUO3PMpr7jQuyi/HZqyHxfKJhVM7eNa5wOKy
 OMAX2fki8AsrUt8Ka/Lv3ErDV4YlMCZM6KaxVz1zdaB30hfpFA4du8L0rpSHLgomuLFa
 16y3BWljC8Ugm/ddKJOzczZ0RIG++yVlHVbpFKzFEiMil4KjlEPzSk/JXaML2aTMXK0X
 q4wEr9/HulRcK8QTRTaz01bqEvtj2Z73mR8gonPazLkiHC56Sa3sXNP8A1s5VaCnjX3s
 WyZq/queKmSxo6aruryzTSPRBw10Dg1eQKQJp8lT5XXlKPYWZJp61erpUGmQP70klMpL
 K8nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319261; x=1796924061;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=plg1LPPZ+aOkskdKFOc8fJPQ4e8qjplLm5ajfZm9STs=;
 b=p5iRUqx4wopwvti8X3Vc+tjkYFgcWGv3seXJYl4ZzCZP8H+NUqOvlexn8j78SjWMrS
 2+lt2CWJE+8Oi0QUU/vBkH8l7Ejh+OsgFnxjQt+yJAys4vZ4ejHqqYafr9vDsRKSCR9A
 DkcHlGrnWPUE0YUaDLQHHjv3/M/BkfCmuMd4tdml5nMm5dKteM66JMEFpabMfKgo31zH
 fAS5h8Ek1gKfx887IfOu2d1yyyRHZdsvjfmJwbifA8QD8w+lIOrFsbdK48O0eB59XCYr
 cTXHxeo8+xMUykigODOsm7VM2LmoRK+5RcbvfoEIbuGec43TIwEZO/7MWo4cZqCFh/E1
 NVYw==
X-Gm-Message-State: APuU4Z8qYwAojEhyXc/0LOBI6V6sxqf4YpJcCzAPd/gUtyoaeY5WaUMJ
 7RSgSxn9URi0ksT8vgp7dKIIN3BKPNh4J6IyoWPUdj/GeAyJ+pNaSr5FPAOxbmMgo/g1zb2aYXk
 yWCWVdU6AmRM+hQpEvBq8PF9ItMXNxxSIj+JapIRfgPFegGPE80mAdqo/AaxT8Pwagw==
X-Gm-Gg: AZFdTZdUGRf9AaxxFr1X99irD4ERgvK7pg5+VvVsJW7v/msW1tpSnp1xHSXD0XPNTVR
 h+hyD6iiXCXgl6K0ppio4dqsHz2GOK3d5/9Ws+HmZdbXfWUfg9cXW+TrfYNFOiPU2DyVx9X3jmL
 JwPev+LAIzYzqfHjxqNAhxv6ccvs+bCDeedNfm4caI1w0kK3xlfyK5MAUjGcajoZwlqmFee8To/
 GaLKQJEcAXAQj62zPoEJOEvFoA4/cX7lVKqwShpnBqFpvlQqejnD+FPel0cUgM+gvTjQLV5Fafj
 clEVV+1vFvjqJ5jJfa2Ads+0o9cv07HzvDXH4OhIsPwawO+19GbYMl6AzshsC374CPsDI0CTMNK
 EQULrNwVe5gchI2WGGEWUX+4DuhNq9PcrVxy8zyGfDiNSZW0NM8F85vWKkqPUiZiCzKUjUKG9oO
 BGYDNXItY9F10AdtpuX8ES9mwm9vl+SC7d/zSc5VOIB3XJYJxTtXUe2Vfec0Ty
X-Received: by 2002:a05:7300:f68e:b0:386:240c:19d6 with SMTP id
 5a478bee46e88-386241b6d72mr39285765eec.6.1796319261247; 
 Thu, 03 Dec 2026 09:34:21 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:386:240c:19d6 with SMTP id
 5a478bee46e88-386241b6d72mr39285734eec.6.1796319260659; 
 Thu, 03 Dec 2026 09:34:20 -0800 (PST)
Received: from hu-sunilvl-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e99fdsm149394369eec.5.2026.12.03.09.34.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:34:20 -0800 (PST)
From: Sunil V L <sunilvl@oss.qualcomm.com>
To: qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Drew Fustini <fustini@kernel.org>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>,
 Sunil V L <sunilvl@oss.qualcomm.com>
Subject: [PATCH v3 1/6] tests/qtest/bios-tables-test: Allow PPTT for RISC-V
Date: Thu,  3 Dec 2026 23:03:53 +0530
Message-ID: <20261203173358.992632-3-sunilvl@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX7whJnNA5I0Gt
 UVg/i/kJR+Upx0AQp7PRkgKNvm2/3mJfJl8gJvvc4e5bGUAtanxdoMh/6o9jiLh5T9cNZpfzCL3
 9dkcjBej3u846u8IlgxE8tGUCJnUTIh3n6JItijmPaeYIydfOqCHtT/VAGqRSf2iQZIiySzjEqo
 hJRyFT25+PSBhZRI33NUEKHVCopkpsC6myU2ydw1s0K9d6sMHF+d2c+JFIMX5Zykviq54nOADRf
 UAaSVdjKdeu3JQVwRKjSwHKvqWrfS7LjkRsj5gXGGzHLv4tak7ThHOCkAFBIouY0/3l0WgD7hR3
 /ldir2hRXhcaiAWsS3AjrudBK3KhgHXGJLBzi/E22u5aD0SGAst1AZBT0/ZVSypfZGXqf1v4SPO
 0u0jsJMsfCVk0bFduOLGV3WLbGmwfjV5RvjGmZ2/bcX/BUk0OtwloTLbsWdTA5i8oTmsCiA1P5x
 gmtlzGJwC0ha493OApA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX+gnqXGosaeqS
 /4yOynb179m4a2L9X2xv4WhsJu2KW5WY8O3i4bjxWyOcwDsHrskShM5H/HS6hp0JBMtlQtaVAye
 hR1P36TCrW7j1JDyNnI2pfJyWj3jvkQ=
X-Proofpoint-GUID: VWw2vH0KFdnfL-p05h68pHpH329Ym19z
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11a81d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=ou02Ivcb4NLdwMP0g4sA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: VWw2vH0KFdnfL-p05h68pHpH329Ym19z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030069
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=sunilvl@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow changes to the riscv64 virt board to add PPTT support.

Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 tests/data/acpi/riscv64/virt/PPTT           | 0
 tests/qtest/bios-tables-test-allowed-diff.h | 1 +
 2 files changed, 1 insertion(+)
 create mode 100644 tests/data/acpi/riscv64/virt/PPTT

diff --git a/tests/data/acpi/riscv64/virt/PPTT b/tests/data/acpi/riscv64/virt/PPTT
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/tests/qtest/bios-tables-test-allowed-diff.h b/tests/qtest/bios-tables-test-allowed-diff.h
index dfb8523c8bf4..94be7a69a22e 100644
--- a/tests/qtest/bios-tables-test-allowed-diff.h
+++ b/tests/qtest/bios-tables-test-allowed-diff.h
@@ -1 +1,2 @@
 /* List of comma-separated changed AML files to ignore */
+"tests/data/acpi/riscv64/virt/PPTT",
-- 
2.43.0


