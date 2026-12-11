Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8833E606A327
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=baDXrzJ3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EPbwvtk9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc6ND-0005wU-EV; Fri, 11 Dec 2026 14:33:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc6NA-0005wD-RP
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 14:33:40 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc6N8-0005OP-Hg
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 14:33:40 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuOpn787675
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 19:33:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=Aq7q/Ff2gU557oxupQX91Ms8LmznWsctykn
 Ucznx7F8=; b=baDXrzJ3CqaexyL+yIcaWFAR8GEf5wAfFF2t5Z+2iND45x+22wC
 gJdwVSpsvw3NXZDRTigOrVI6CI5H2yxYwLletU8VM5F/R4qPRJNuXiA1vf4Y/EN5
 tGQKmsIIgJPm6QfdbQLtZnGfcGx7mNk2F5+XCyQhdKHy+Uddxd4qWgTvUdl9jz/T
 zQQhWan3yP+SX16S4o+XHpY1h2Fj7bPdepTJeVNmMPW6fos/1KP6eWO0FvFZLxA5
 4fFwZqO4v40yxD1oupnJV2Jg109arxpRcL7R+PRZjDja9rcsgghExHJNrPcuLU2U
 eIdrbONxtQ4lR3SFSH/Ok/Njn/iAYZAAqig==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv31eg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 19:33:36 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8b5e3b5daffso1990305b3a.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 11:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797017616; x=1797622416; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Aq7q/Ff2gU557oxupQX91Ms8LmznWsctyknUcznx7F8=;
 b=EPbwvtk9TlIxeFVAKRabxDeFFVCpHXGnqiY3+9Ac7wLfnlv9SvMGyYnoKfyQVCwuCM
 muhM22+xPSu/FvopCmwqW2Fe2ECNa8lYOPxeY9+f4P7BKqL6o83ByGgy+DO1OyMOtu19
 a4XvEDk2QvXuwnUqJ9FUKqRKpDvZDAmGL89bJtKrqGOwnh9XGLAA/NQCwuVKDD31n8G2
 nPQrNmdCzuvjV+aPrzt8raLci3iunZWbtudjgAsEaXDs0CAUuVLPP9sSoFESiOHw415j
 pLZ5gFrGHLb8CCOFfTneXUb6xleNeihURzgyjY3cuSX7nt3yEnanLPdCP/SZ1mazSCLS
 BI9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017616; x=1797622416;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Aq7q/Ff2gU557oxupQX91Ms8LmznWsctyknUcznx7F8=;
 b=oNHJ2MoR66mwVB0i+1WTrdfSJn98uOrboYnpmZVQjNl5j/PVHCv599xsKFSY9whOuj
 o96U37zut4t7CPROHeo8Bypkcw3lYN0LpFzSlLKxmghGXUTtOrqDRlgzCVfk+saIQZ8T
 zOyVLc3MR5kZF9Xg4Dxglmw8vuoZaryR9WV3WSG/YUPcE3Nea3EGt+Iroh5giKeWpghg
 PckgC6eEu+/7Ud1d6oyZWGchkadmVfLeT0EF7zmA3y6unpa4q7uj6PJcz/mpwkCgxGx6
 BTTz8VzQHIPgC8kRyGU+ctEqSQbh0U4nMQx4Rh3eu9FqqvBHhiUb1E1PGUG+6GKDM+FE
 EZSQ==
X-Gm-Message-State: AB4q+uECrxvsnyzyzQL1uhRnsqEqlGTYbZX17rmz5L/fCLCLngFlGLls
 3dZliUgtTeNtkYRWrdS3ZaHZ+KqQQkoViY7Fz2bGPTX7/MI+op4fJu6xhY1VqJbr/maRLbkHqR0
 Bgj2kFwgLuEOxpdeZfWpJKVvawlQI1rlwMPZeymX9fOd2qiPEsrYw0gaqm3IGc/KZmg==
X-Gm-Gg: AZFdTZdcqh84LFek5rqgUz9qxuQdJppaQc6BGg3+lFveqcZtgv09zqa7rpAUOB960qm
 HoBVxtqNsyMKlIfGzwWQKNO7OlIOq14AK8rfPW5qVIVRIL6+WlZGL6zXIqNWepy0QbeIxkNN5nV
 h/b3Veae5s3Qmyv0ShDPv01yQBtzh0Aax8BXxC3D64YJdlXaR+HI5iTSmL1DfpWa6BgDuBuoECu
 LHNOv6ekreEBKc2pU9h7yqGY8fNYUJz2pGcHHC1msCGBjhhZ55nN4ppNIM+CuPo8qcVvsEmdLm2
 Uu7zJZrs5YeVcAdbrfkbMbLWw3hSlbCgas4x1bp6KmJSNU4qkha1XUQkl6aDlG74T+0FJVHe8Ek
 XTMT4mdlR+1akJb4Ikt65VPMxWIONmhElvnuUIeTQpRYeEz9lI/KAN5XzNMBv/rmeDET/qVrLvE
 ZDccIDjt+M8QId+EpH6K33Q70T3AiizOrKiEbN
X-Received: by 2002:a05:6a00:a90b:b0:8e1:a567:6aae with SMTP id
 d2e1a72fcca58-8e7c469c298mr4173835b3a.8.1797017615700; 
 Fri, 11 Dec 2026 11:33:35 -0800 (PST)
X-Received: by 2002:a05:6a00:a90b:b0:8e1:a567:6aae with SMTP id
 d2e1a72fcca58-8e7c469c298mr4173815b3a.8.1797017615128; 
 Fri, 11 Dec 2026 11:33:35 -0800 (PST)
Received: from pc.taild8403c.ts.net (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f2a3606dsm2396473b3a.54.2026.12.11.11.33.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 11:33:34 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-stable@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PATCH] target/hexagon: report architecture name to gdbstub
Date: Fri, 11 Dec 2026 12:33:14 -0700
Message-ID: <20261211193314.3297648-1-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: e-MorrE_gep3_mDh06SqvMzprHk1y4bL
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c5010 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=OPIrRinFT4dddJ6bA10A:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX1H52TMziUr8t
 rXETPAKQJusIBVt0G6G9E3kRCgtMIbcreoERNc29/wI4O0EXFFOW4I+wyOXrgYpQ4JZ1wWG9NSN
 r4SBs3BFWNYckOmr7OJJ6vsLCLfAnxXInxkMhTrFnhi6VyMnLup42MnBg83JjKx7kCrTV3KMkYB
 p+YRC9wGYzrz0jWtZuvFC4q7+L99cZ0odymyLUF1kgHZPMPCAWm/bzs7fnFm7nx0rwOJ4jQxtnE
 OTDbxqbQdWBte6eO9iJiEofHlyNMUwXsANdO0ww29DZ39dTTf8iHnSHvK1m56Wl4BgpINowy7l4
 HnjPYB/MaG212XkfLYsCVwMUgAWKGDKDjAUIEBjlhpNQPZXlnAUpw1ksxSkx8f1KqRVCOOIZiga
 6QRlybSRTYrIfmJGMJPTWAeNgxV2QEg5+uIBaqgWGPpSX+TOjjSAoehQ4v+6qmt351BgE1qR/ml
 76EW57YZgpP0M4uHEOw==
X-Proofpoint-ORIG-GUID: e-MorrE_gep3_mDh06SqvMzprHk1y4bL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX5slikg9lkXqu
 QD9DZzKAZVXiW+W8D4jLRwzBcCimGHQw3tZ/2NvRh0NNbAPUgJPFaJSaXUJHksqRvmy0eOCtu7l
 WbAVOrnF+HkaiPjRrQA5ZG2qTyIsgU4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110077
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without gdb_arch_name, target.xml contains no <architecture> element,
only xi:include of hexagon-core.xml, hexagon-hvx.xml and hexagon-sys.xml.

LLDB only follows those includes when it already knows the target
architecture. When connecting with gdb-remote before any module is
loaded, it does not, so it never reads any register description and
fails with "the debug server did not describe any registers". Stops
are then reported as SIGTRAP with no pc, and breakpoints can't be
matched.

Report "hexagon" as architecture name, so LLDB can use it as triple.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 target/hexagon/cpu.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/target/hexagon/cpu.c b/target/hexagon/cpu.c
index 3575b31d196..e180b77fbd5 100644
--- a/target/hexagon/cpu.c
+++ b/target/hexagon/cpu.c
@@ -941,6 +941,11 @@ static const TCGCPUOps hexagon_tcg_ops = {
 #endif /* !CONFIG_USER_ONLY */
 };
 
+static const gchar *hexagon_gdb_arch_name(CPUState *cs)
+{
+    return "hexagon";
+}
+
 static void hexagon_cpu_class_init(ObjectClass *c, const void *data)
 {
     HexagonCPUClass *mcc = HEXAGON_CPU_CLASS(c);
@@ -964,6 +969,7 @@ static void hexagon_cpu_class_init(ObjectClass *c, const void *data)
     cc->gdb_write_register = hexagon_gdb_write_register;
     cc->gdb_stop_before_watchpoint = true;
     cc->gdb_core_xml_file = "hexagon-core.xml";
+    cc->gdb_arch_name = hexagon_gdb_arch_name;
     cc->disas_set_info = hexagon_cpu_disas_set_info;
 #ifndef CONFIG_USER_ONLY
     cc->sysemu_ops = &hexagon_sysemu_ops;
-- 
2.53.0


