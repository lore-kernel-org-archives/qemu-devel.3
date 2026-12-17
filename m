Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB51606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HgTEH2kw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U2RsI3YX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKFP-0004di-Jq; Thu, 17 Dec 2026 17:46:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeIqs-00044x-S0
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:17:58 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeIqp-0007YX-Uw
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:17:25 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHJm34A417754
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 21:17:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 AoiHMXFpE4LNGZF4rStD5oGfMtA3A3RNHYEemxyEC3o=; b=HgTEH2kwx36+gA7s
 2grolAhFmTTT2vr6ieTNQIPHlB9+c2LdM//RUVfTxB7qf/Uo86L4RF5JXRKxqbgc
 o3p8UweCjOD/sqFGeXVnng5FwJsZqbggFOrXRhQ5ZW/zfTUWPjRidPEgVf88tL7S
 2Pk5niZDYZB+a6HNhyQRqB2jCLWYGi2p7j8todSrDkZIY6BLv5m/uq4YnDed5H8c
 7OTNBmrqP4d/OHZdTSaE/nmN0BKlO8/UbAVF+jvXT4z/en/Ili6Gd4TOlZFMv5N6
 nyC12N8XnkCz4J7XfFWCcc99Egfiai6Qi/JH1mRcnZxliUm+glPXehVM3eZ/XGWZ
 QXDl4w==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7a8g2k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 21:17:22 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7cc450e6dc2so760024137.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797542242; x=1798147042; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=AoiHMXFpE4LNGZF4rStD5oGfMtA3A3RNHYEemxyEC3o=;
 b=U2RsI3YXeCyM3MU7mEqqMe1C5xGbRx2g34HWgzadeOlK6rk8mRl4EqaiXGUMSY0KVn
 ldovxd6Nw9roG8ZxHJNwmmoiCTsP4nqT0NldlBcJH+2I+EGkGWPG8+6jUdASAD1S+Hvy
 RdQu60wLYgY2euu21t2RxYywZkj3JNN8FsyZ0xhYwoXCx9lpBKTqhNxcYK7LGz3YQ+/3
 l87VLIEaJYRxjsxbWBjOCXlbpDAi6kIVWRTuZZcDIkp1lgH3AAEnhir94YvTr03Jy/yF
 kINzz5CvKmeV+UNbgWCd4o9osRN/LqS4TOeDuvduX0sgwzrxAOIepfm8+sKrDRD05IvT
 1WiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797542242; x=1798147042;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AoiHMXFpE4LNGZF4rStD5oGfMtA3A3RNHYEemxyEC3o=;
 b=aMDt0QbkAgi+xbxaEleIGbqD7WhhZVDRKCJ+Uo8bP8QyBBlN6UI5+cOwSddbvyL0JN
 vVNwwxsDTRYRrArkCy6kLBFRePSMl89r1IJO/eFxOmcaORDHZksLtfpqBluZqt0b6kAS
 p29jsfOVgjY1c/jO2HfFj39v124Ws1BPWXF2ZYgVBQUPVH+OjQv8fqOFvEHa317lkF1N
 +/KU1q3uRrjPiHAuVmCPXpncmJbvPp/GX+F09QnKCacHGQkHrMm8FiYg/3UoD6pTY6bU
 vOOiSjb+DRGDOWHjF2CSvrBfnnzgnNjqSJQD+MqRFFKAK0GoXarNCgwxZYVcANjY+bzh
 qX1A==
X-Gm-Message-State: AB4q+uHeYKBg5z8gBshRw6R65Gsw9DpR/KUKe5v/3bkpcj4TRGsPg/xO
 iFivERNK/KQYF3n+ZMl3vdHi2qc1M5MUpZdrRwUXaNmz64QDBQXgNramzU1z3sc4cUOIvp4lMXI
 yLUgPyH6R/8AVna7msltASx7PFMzeJ/a5n1yrhfS7wLvm2T06o2U1K7eSds8S2LoCRdW3
X-Gm-Gg: AZFdTZfkMLhYvsovYP9pSiVwau8u5+nRh3zE4qrkJnGXBk3u+ICkX9VdZZW6CQEzh+I
 1/vd7+LWzlZI+Y3XTjIO1DxpEFVOm/dQSGcCn7QpgPuRWHWekFrjq5M61iR0Tx8OXQcG4yb4ZXt
 y+1VmDTnJPcGXpvvZ6yDr+hMNkUpX3hC+xpVJMjNvhuvycFSRI7C+qhxdvhu/ItlGN4qnBGKHhD
 BLdvxC81PJh0ZKLiNPQLgotgZwnFKxSaIteNEsgEl53RkIV6QfBuQVEcA2zug5ExTG9vggTIIM4
 OtqiGF3sTLPv1rkNV4DtPXqtViK89xIwXnXu+WCTzhTfck587hU6YvuqTaBK3Q5lyIDL/ga85Nd
 syHF6dQaxD8XP4iaXQwMaeSzmVJzLtzkwibphKtCJq9Di5pbtf4e+kvdXXrnTsy7CYb7+oAbpM+
 1fuhUCKD3BFPE4+3AAoEtqIR4M
X-Received: by 2002:a05:6102:5088:b0:7db:b79a:47e6 with SMTP id
 ada2fe7eead31-7dd7cfa1d81mr66679137.11.1797542242029; 
 Thu, 17 Dec 2026 13:17:22 -0800 (PST)
X-Received: by 2002:a05:6102:5088:b0:7db:b79a:47e6 with SMTP id
 ada2fe7eead31-7dd7cfa1d81mr66657137.11.1797542241519; 
 Thu, 17 Dec 2026 13:17:21 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd31e9sm248835695e9.14.2026.12.17.13.17.20
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 17 Dec 2026 13:17:20 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org, Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: linux-cxl@vger.kernel.org, Anisa Su <anisa.su@samsung.com>,
 Jonathan Cameron <jic23@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>,
 Junjie Cao <junjie.cao@linux.dev>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-stable@nongnu.org
Subject: [PATCH 1/3] hw/cxl: Report PERST# state in the Get Physical Port
 State link_state
Date: Thu, 17 Dec 2026 22:17:09 +0100
Message-ID: <20261217211711.70009-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217211711.70009-1-philmd@oss.qualcomm.com>
References: <20261217211711.70009-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b245162 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=NMYMCGCTa98wAcrczdkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4NCBTYWx0ZWRfXx3f79ravqkIB
 +EStX1qQqhWpmsszDUPEllQrKyBLSPu3b2sJarq04DPYzuRi0KOesZ0gNHRDOhF32LtpChA6G2P
 TQR5JipZDe4dz0VF/fLklvqgGA0I2hY=
X-Proofpoint-GUID: TTeBWi2mljVy4dImPbMfyQREhVqUifLB
X-Proofpoint-ORIG-GUID: TTeBWi2mljVy4dImPbMfyQREhVqUifLB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4NCBTYWx0ZWRfX25Y4Uk6thoEA
 GwWIaOkJ/QnGv7c/tBjEOe6oNpf7B39LMFZLQfXBwA1wYJZ6/HKoR8Exkb2VcJD+6DUheSPjxxd
 jbF9frOsIewsNURu1TdO2CXji8QBoubXBRb1mXmHi4JB3qjJCUA1rqW0PBXCpQVudAtaba+ZY8f
 0R942yLlwRqxk7i5TUzaUb7M3IH7rBbhqULM8JyJwNr5VZJBKy64GRiTwoTvRwUO7eTdxBMyZBf
 CG+lpOfCvb7lIZukPuqpZwK9t+pw8kN2gPj/I6Mx28XCJh9z0OIV4alQFw4aPEbZKr6gJolCzNf
 32/otxobbxi4YuhEIdyNu24tOXorWweA2d4Ia22DWS579XqXSR/Q79CkIC+nRX6VYbK/3SYqDxI
 nzr+t4j1dwO9j5Br2fxDU0/7dtWKOiQJp2NmZyfP2x2zwwGJNv16/yycVcXpTdX8PPHh+tVX0rE
 zN7oc1fo6qmo/pjuShg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170084
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The link_state flag was set from the perst pointer alone.
The pointer is never NULL for a downstream or upstream port,
so the flag was always reported as PERST# asserted.
Use cxl_perst_asserted() under perst->lock, the same lock the
assert, deassert and cold-reset paths use. No other lock is
taken there, so there is no nesting with the reset path.

Cc: qemu-stable@nongnu.org
Fixes: 6e1410fdcf70 ("hw/cxl: Add Physical Port Control FMAPI Command")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/cxl/cxl-mailbox-utils.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index cbd6ebf9fea2..fe7fa332c003 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -703,7 +703,12 @@ static CXLRetCode cmd_get_physical_port_state(const struct cxl_cmd *cmd,
         /* TODO: Track down if we can get the rest of the info */
         port->ltssm_state = 0x7;
         port->first_lane_num = 0;
-        port->link_state = perst ? CXL_PORT_LINK_STATE_FLAG_PERST_ASSERTED : 0;
+        {
+            /* perst is always set for a DSP or USP; read its state locked */
+            QEMU_LOCK_GUARD(&perst->lock);
+            port->link_state = cxl_perst_asserted(perst) ?
+                               CXL_PORT_LINK_STATE_FLAG_PERST_ASSERTED : 0;
+        }
     }
 
     pl_size = sizeof(*out) + sizeof(*out->ports) * in->num_ports;
-- 
2.55.0


