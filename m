Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F971606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l7s4FDC4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XYbeJM8U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAiN-0008Fz-FW; Thu, 03 Dec 2026 12:35:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhg-0007zF-4s
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:34:53 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhe-0007R6-3r
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:34:43 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmNd71101121
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 17:34:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=FR5ZlH+MtnC
 Qxhz0HobCYl5ZzPbLqMYTPKglIEc4fjI=; b=l7s4FDC4xP1hDKOrEBP2YDfNj10
 pZzZHjWDHfkhmvwhjFWHCYyPFlODqBfPZghYdvYVG+rCbR21JhVetO+myRDE7Kf4
 GLrtyuZicJhys2+ywap/BvxUFQKZYEOWolO52wFs4IbqmzAAirU/p4RsiE+jF6rL
 594VP4mQyLAECAvv+NKN9/mkZEkSDat9397s+tXVa55nx7YJOXXjobaBqm7RN8aW
 sPasyt3q5w8HwrXPFNybZ6QTNrM+c4j5fKQ8UOf/l+YjaweUrgK1uifYkAN/Uizn
 6MVUvjjHcOpizHJzaMvBIHfNY6/6cQFTRpUAH8hLDGOGgAzawPwerzfUhIw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqk0b1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 17:34:40 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386177b0516so11012746eec.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 09:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796319280; x=1796924080; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FR5ZlH+MtnCQxhz0HobCYl5ZzPbLqMYTPKglIEc4fjI=;
 b=XYbeJM8UrUUxi2E4vPQrS2pu6JtiUR7C/+ipJI43yPWQnl52re5kAackG3WlK6FmHt
 DGM/Nkt6Ne3G1nq29Dm+ujZoLe0zq5BSFF3rtpSGEO4zRvtXGeJZdnW+on/dx6Pk8hoP
 HAPoHRrCwsfJJ5d9nGzM2z0T1TXFE84294vabEwWUrX8hfcLiSfiOyno0nhuSfEG1+tR
 Ntj0TglWy+PLiVDiepqrlVdjdvfsZLHaVk1b9lkBp4tKtDbjTf8dlKMHo01HrcRQyRSO
 lGIb9t69jFCe85EPnM1XVTqpwE4ONdRqEl0F+ywWep6jDEY8IFkJQaiN6Taa1hdrKk8p
 6a6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319280; x=1796924080;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FR5ZlH+MtnCQxhz0HobCYl5ZzPbLqMYTPKglIEc4fjI=;
 b=N/8qMqUVd8BpHQro3jAbfYgotcCW9Aez34R0GwZ1r+AE6LcmobHIftQ++A5oYVuSmD
 Ly33WD30mvg62Vn9++1svdZs4XsY+3WQU58DvRZ26/4iDHyp1Bcaq715MJHRJDEvUllD
 f6syqXG/bovF3o9novFsrYroOcAkXTJ7h4X3rn5eTH3kCMW00jTDsVvNDXVT97JgE731
 cqzQ3isAspHn2GZnXNWeeOaHgek/fxiRdw2AS44sVGXWEfUaerZBWz18GVXCUR7kZvyP
 9iHpQzinxZqSJ/ykEJFbqyNJQ//T3t0pp2u+RZ38HLSoRuTRcMwJxUoagKqj/yoiWqJH
 Ctbw==
X-Gm-Message-State: APuU4Z9JPIM3jSy63dZW097g7Ot5M/tFbtWZXxds7Wippt9Sf0PDOw2M
 CJ67d+hgBAI8IAy6i8InCpxUHTIkXyPqVDEtao1TDZDejGcp5ZwEuMMWVgZPao6mZU/hQbfZ4ri
 4Wf9JKGFSj6WAD5lTMwSizqDqMu6nOVABI3M4KByKnu80SNeOrsttzTFqoD/xP5cG7w==
X-Gm-Gg: AZFdTZezkVmimT+VnLHHeUwTFLNIotvZYQMItstJOpKoN0Zho3iBb1GV9YCeNKX3Hzx
 pyG/HWO0Qs0TbFwh1Vlr+J1SAjpAU4/fEdzKJD9Dc9HEGCeVTvC4bp5LiWQVvXzPyX39ia8NmQB
 MkMOYWdYAoyJ2qjaLTI94dQ9Xjp3kl5hCAbYU5RZxZwziOkKM7BFeOjfMGIgvruE7LD+E1OUkF7
 OvRf9zZiJ6ujUwyObahqhBAoLMAidJzIBKPvrhIADHiVTctl5TIscU7WDK0xiTJP4nel7xf+DwY
 8eJfg79Ja7aSOe9RjcM9GR6GBYhfVwAGYt398h86j15HjXLiVWhJt7fQBjOK9Z21S6XR9wtjRKl
 Qqx/jNGa4Zw4jt8eze6ZSY0bqUs0LsIBTc6u6b8umxA0G4TJhcZzPMyPDbleyq0IP50TA5XH5Rp
 fMvdTLpT/RsdslhFgbDvBfTNYbqS7EpIfqNDcVB03rPDjQQ34KbLR08YhGkpjk
X-Received: by 2002:a05:693c:8819:10b0:387:30df:333 with SMTP id
 5a478bee46e88-38730df035fmr6720821eec.11.1796319279897; 
 Thu, 03 Dec 2026 09:34:39 -0800 (PST)
X-Received: by 2002:a05:693c:8819:10b0:387:30df:333 with SMTP id
 5a478bee46e88-38730df035fmr6720794eec.11.1796319279223; 
 Thu, 03 Dec 2026 09:34:39 -0800 (PST)
Received: from hu-sunilvl-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e99fdsm149394369eec.5.2026.12.03.09.34.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:34:38 -0800 (PST)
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
Subject: [PATCH v3 4/6] tests/qtest/bios-tables-test: Update riscv64 virt PPTT
 golden reference
Date: Thu,  3 Dec 2026 23:03:56 +0530
Message-ID: <20261203173358.992632-6-sunilvl@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX1bjaxeJ6Zq2h
 05JMDpEMdisRr595c2LV5IVXL5exi9neK/eMktavdrlLR6rrUqXHzfZdf/6SckSBqa+Oryxw90y
 MYEArh/cAryEr5O1UAPRkJUdzDaVfwq04Nuep8T8mHzsGXstUm+5fPXAQ1O/2V+SwhXXP/9o6WW
 nFX1AVbr6EWYt+P/IR4dTS76sVx6XGasF/bbG857S5ZXkPtBRIgVnuF4AaNbdBIb5fgRWRJEQfX
 8tCsBE3nNOX2Dr1L6/dFcm1hjsyS/VWgrkCrTSoAX6OWBnV8zwcPNF+gQkUVZ62xE8KOaYp6XXe
 FKRxUxty2477P1YGF1iuiixKTzL1y3ZN1iF0BnOjOnNfwGAI+7PHtcFKrxUw1RkO07vYaDOWzs6
 o89CnBSxjC3GPxjtSMf5BbIy+Xa+WHx0LVpA3neEEVCdtkaEER5CIy1AHNW2C6HLhFknr+4iIOW
 1Va70S1xOmuqoZHq77g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX01wzG+QwNSUi
 fbSxLu/VeLN+qn4xntOX32GO1oWlOOaWSTpovpf2kUFgnyzD4RrE5kVHdItsWp1yEFBU7F4q2rv
 eglEfWdVz7n1eIdWEOsowEpZssVcNG4=
X-Proofpoint-GUID: WcWG_veloWl5bhop93AjXz-zqs7L2WTp
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11a830 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=7nS_kZPvwonqTfo6PMEA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: WcWG_veloWl5bhop93AjXz-zqs7L2WTp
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the riscv64 virt SPCR golden reference file to have the fix for
the UART register width.

Diffs from iasl:

+/*
+ * Intel ACPI Component Architecture
+ * AML/ASL+ Disassembler version 20230628 (64-bit version)
+ * Copyright (c) 2000 - 2023 Intel Corporation
+ *
+ * Disassembly of /tmp/aml-GDHZZ3, Thu Dec  3 19:37:00 2026
+ *
+ * ACPI Data Table [PPTT]
+ *
+ * Format: [HexOffset DecimalOffset ByteLength]  FieldName : FieldValue (in hex)
+ */
+
+[000h 0000 004h]                   Signature : "PPTT"    [Processor Properties Topology Table]
+[004h 0004 004h]                Table Length : 00000060
+[008h 0008 001h]                    Revision : 02
+[009h 0009 001h]                    Checksum : 27
+[00Ah 0010 006h]                      Oem ID : "BOCHS "
+[010h 0016 008h]                Oem Table ID : "BXPC    "
+[018h 0024 004h]                Oem Revision : 00000001
+[01Ch 0028 004h]             Asl Compiler ID : "BXPC"
+[020h 0032 004h]       Asl Compiler Revision : 00000001
+
+
+[024h 0036 001h]               Subtable Type : 00 [Processor Hierarchy Node]
+[025h 0037 001h]                      Length : 14
+[026h 0038 002h]                    Reserved : 0000
+[028h 0040 004h]       Flags (decoded below) : 00000011
+                            Physical package : 1
+                     ACPI Processor ID valid : 0
+                       Processor is a thread : 0
+                              Node is a leaf : 0
+                    Identical Implementation : 1
+[02Ch 0044 004h]                      Parent : 00000000
+[030h 0048 004h]           ACPI Processor ID : 00000000
+[034h 0052 004h]     Private Resource Number : 00000000
+
+[038h 0056 001h]               Subtable Type : 00 [Processor Hierarchy Node]
+[039h 0057 001h]                      Length : 14
+[03Ah 0058 002h]                    Reserved : 0000
+[03Ch 0060 004h]       Flags (decoded below) : 00000011
+                            Physical package : 1
+                     ACPI Processor ID valid : 0
+                       Processor is a thread : 0
+                              Node is a leaf : 0
+                    Identical Implementation : 1
+[040h 0064 004h]                      Parent : 00000024
+[044h 0068 004h]           ACPI Processor ID : 00000000
+[048h 0072 004h]     Private Resource Number : 00000000
+
+[04Ch 0076 001h]               Subtable Type : 00 [Processor Hierarchy Node]
+[04Dh 0077 001h]                      Length : 14
+[04Eh 0078 002h]                    Reserved : 0000
+[050h 0080 004h]       Flags (decoded below) : 0000000A
+                            Physical package : 0
+                     ACPI Processor ID valid : 1
+                       Processor is a thread : 0
+                              Node is a leaf : 1
+                    Identical Implementation : 0
+[054h 0084 004h]                      Parent : 00000038
+[058h 0088 004h]           ACPI Processor ID : 00000000
+[05Ch 0092 004h]     Private Resource Number : 00000000
+
+Raw Table Data: Length 96 (0x60)
+
+    0000: 50 50 54 54 60 00 00 00 02 27 42 4F 43 48 53 20  // PPTT`....'BOCHS
+    0010: 42 58 50 43 20 20 20 20 01 00 00 00 42 58 50 43  // BXPC    ....BXPC
+    0020: 01 00 00 00 00 14 00 00 11 00 00 00 00 00 00 00  // ................
+    0030: 00 00 00 00 00 00 00 00 00 14 00 00 11 00 00 00  // ................
+    0040: 24 00 00 00 00 00 00 00 00 00 00 00 00 14 00 00  // $...............
+    0050: 0A 00 00 00 38 00 00 00 00 00 00 00 00 00 00 00  // ....8...........

Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 tests/data/acpi/riscv64/virt/PPTT           | Bin 0 -> 96 bytes
 tests/qtest/bios-tables-test-allowed-diff.h |   1 -
 2 files changed, 1 deletion(-)

diff --git a/tests/data/acpi/riscv64/virt/PPTT b/tests/data/acpi/riscv64/virt/PPTT
index e69de29bb2d1d6434b8b29ae775ad8c2e48c5391..15598a9b8a3cc0cdd50bc1f77c73ae0ba728a272 100644
GIT binary patch
literal 96
zcmWFt2nk7GU|?WUck*}k2v%^42yj*a0!E-1hz+6{L>L$ZK{PUeim9N9aRK=jNMZmJ
Cwg&+K

literal 0
HcmV?d00001

diff --git a/tests/qtest/bios-tables-test-allowed-diff.h b/tests/qtest/bios-tables-test-allowed-diff.h
index 94be7a69a22e..dfb8523c8bf4 100644
--- a/tests/qtest/bios-tables-test-allowed-diff.h
+++ b/tests/qtest/bios-tables-test-allowed-diff.h
@@ -1,2 +1 @@
 /* List of comma-separated changed AML files to ignore */
-"tests/data/acpi/riscv64/virt/PPTT",
-- 
2.43.0


