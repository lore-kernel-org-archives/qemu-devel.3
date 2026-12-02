Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A87606A32C
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KVyRSsHz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ecQH0dRy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYry6-0006gr-Nq; Wed, 02 Dec 2026 16:34:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrxz-0006gF-R7
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:34:20 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrxx-00014W-TL
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:34:19 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LGoK32211522
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 21:34:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=vHwaBHcdNJCALhYNBXJ94NpClnR1tJ2uN/M
 GJwrcJIs=; b=KVyRSsHzsgn1TVEXohq6liXKR5J9l6ucSIc5ENKUeswwmbceflc
 dkg422NT1K6y/uQ/jEbxnLMLb+fqdCpRnCvsnpuQDN023A45vN6XLkKlK+yMJYYs
 qaFXxcobUkNDGHMB4iFA6c5QTyQM74tIBXSCYyPC73M1ARGAkSbwvpIykxDsws3P
 GoG4tXip0x9bH0w0uZNrOK3McaCcvoT9nly+aU56y8OS8BArC0Osa9sVNqkYO1X5
 mII7fzv+Jph7V4GVYYftX609SP4iWt8q5fbUxs97UCnxHCxvXSvsqEYABsijv1cj
 tK4+/ByO6yjxj7l3SYcSDHsfHr7VU2isLwA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj432eq1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:34:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b4b76a2b95so12808216a91.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 13:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796247255; x=1796852055; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vHwaBHcdNJCALhYNBXJ94NpClnR1tJ2uN/MGJwrcJIs=;
 b=ecQH0dRyPdMR5HH2RDg+YSdan6Vo85ciXQemne1rwYfy76WKe6yU6c1j7+UYxLxEmk
 vVJafQEUGkv4uz2jQa5MQV+fwhh7ANjLbZF1f/r7Z56jfQyDuNrbz+Zb3AIPcNXT913G
 Fsu32M6+9U/1BzQliCizhCWryEaEKYyZAt7+7mxchpRIpJcgdRzdKR7rEF++rgKijdrN
 Ue5Q8ELu+a7/YMCOlv2QJpwqS+wCeUCbS2LHFmT/5VhxvWyY+RyJFWRkQZ3ngP9Y214N
 Fxga1GFMJ+is/eMcVZEJVANAVghGV/d05ofM2bo++6wnoufQdxDlkmVrx4h/Y/5Of20Z
 AH+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796247255; x=1796852055;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vHwaBHcdNJCALhYNBXJ94NpClnR1tJ2uN/MGJwrcJIs=;
 b=PKv4jO2Ke3CtSqNnBh5GgszGUu6L6MYsI6mZONwLl6o+/CyuXz2lztSm39Mi8k1MOO
 gmJkS8aFhI6I0k9GX+/HkLIghZUySgSP2lvRs5SyqVIT6rhnFd/UWr4b/uGqkTFdK1Et
 uZkH83V/BAU/6t/VzLyggJFPTH5EoP2SbrU48VkWQoc2fxeUCVuZ0F1Ga/iFCwJyIQCr
 7genuj1sarKq8k75RGjSZK8hLQpyOIR5B9eUBLbQA4MatVCw1KMd1g9+6ErjwMn8T5t5
 +c3xYFqdB7eZUIJzZnQUeUTRMaA6Hua/yrfhkH3yc3Ur0oh/dMPjl4yR1TIovoTocdZz
 0YEQ==
X-Gm-Message-State: APuU4Z8cWecMtSkyLCnqomV1WWUznplpVnBwqBnGmrTBsf7vCcrTq1RH
 a7XtxQXgavNubbKWx08eWozldXhLlKOjQk3LVoxzHDPtVReQf75396WnyKKyp+ruK1EanSUITMn
 wXw+loikkDEBgpIqv4uva450yz6KOWImiEaGI3sv7xrdQv17Y2v7bbSQX1f/ZSRuUlQ==
X-Gm-Gg: AZFdTZc0E/7A7S1YXc4retxLyo3db13lwqvYHj7/EwvZGrqFh+WBYdaoOm9je51R5lC
 zxJhq1BInKLbVGVJj+MZH4i1wZIn/dY5OJuq+oK7I7Sii+F8AdYOYZ1rOHcsPJwFzepgsOb3um5
 ewQ+SnlFeFHwK8A9zLMKgGkkEjrvHcVCRZBA/Bi2V3pHlLaXkgNqCfMD9iiEXabJtTFwxtntMC2
 E2beFlK6shaeCJ402C1hBi6L6OuEXy8o8BwAslyHb+uuj2vLlRs/5DF9H3sM9M4uzi/fuuMKdrE
 QIoVW0L7mNi1FvWkcxkmZIeEC2ekzFfVd7gIWfSrC32YgQSEQmDWo1u7ntJFNNaITorrFMIpy06
 LcNjeQD3pizOv0LSqtM63pzmlerBisQwSn9cSFitOLVG3ZBzzynRABVH9k68FP0l5a8uswJdGh1
 an/ydzaBxlbmwhTTxWZPSK/J6eLuqhI36OzEQ4
X-Received: by 2002:a17:90a:e705:b0:3a5:147a:3b63 with SMTP id
 98e67ed59e1d1-3b41c7e11bemr40674900a91.8.1796247255142; 
 Wed, 02 Dec 2026 13:34:15 -0800 (PST)
X-Received: by 2002:a17:90a:e705:b0:3a5:147a:3b63 with SMTP id
 98e67ed59e1d1-3b41c7e11bemr40674878a91.8.1796247254644; 
 Wed, 02 Dec 2026 13:34:14 -0800 (PST)
Received: from pc.taild8403c.ts.net (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b6fc28asm32235348a91.1.2026.12.02.13.34.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 13:34:14 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 "Fea.Wang" <fea.wang@sifive.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-riscv@nongnu.org, Gary Zancanelli <quic_gzancane@quicinc.com>,
 Jay Chang <jay.chang@sifive.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Gary Zancanelli <gzancane@qti.qualcomm.com>,
 Frank Chang <frank.chang@sifive.com>, Jim Shu <jim.shu@sifive.com>,
 brian.cain@oss.qualcomm.com, Mark Burton <mburton@qti.qualcomm.com>,
 Max Chou <max.chou@sifive.com>
Subject: [PATCH v2] target/riscv: add SiFive S7-AD CPU profile
Date: Wed,  2 Dec 2026 21:33:57 +0000
Message-ID: <20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX7SmpCgOMUEbQ
 sdbs0BY6p5zKKfp6FAJIYrNtQIu41ejKgsvEbV7cnIZ3XLYB6YFtQe32kdoOlRzyuLQm9f+w7m2
 rOuCiD2Hf8K5q8j8yIMiVyAExhrtESfAC9Mj5XlUguUdpb3025SrycWaBmFvTdR2YkbSPhmsrlI
 RlQTjL1jOkIbT96ft+AzPFIPKAllMpMII8EkfDmGwga4nmWzYY2I1nV2t/EyeL6hhHDqyP+yZ3z
 V1CRqo6FXqADTSBn7myTaekgj+WqJmfMuDbROYAjhCEomklLqAVR6yPc2F8s9Yy1kUqI1WQNXkm
 NBQTpyT7Rjuga/0njsGDgJO3hxksyk8CfgnVOgsC9VEDaO6n4cm0Tq6k8cumuEwtLcjePMopyB0
 ZYkcaG6PcT7yYiGzTbxExSLkbE88FHx89gTyZAKWbasYaG9jHWYXRkbM7O4In/MhLQ7Xge7Dzh+
 eq/qstu3V5cx07tRRyg==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b108ed7 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pFyQfRViAAAA:8
 a=COk6AnOGAAAA:8 a=JF9118EUAAAA:8 a=EUspDBNiAAAA:8 a=qG8Q9LRaRvQBqPQxwa0A:9
 a=iS9zxrgQBfv6-_F4QbHw:22 a=oJz5jJLG1JtSoe7EL652:22 a=TjNXssC_j7lpFel5tvFf:22
 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX9ZnMNuq6PX/9
 S6FQozKamVNvDbgxmUWIurONEKx4xCcdqRK6gcC2GdBLTlnf5ubCNt5XFtcPMt5KQI0FUKacwRx
 0eY6DNrpebOXwklJuFOq9SGnmGxOhe8=
X-Proofpoint-GUID: F7J1qc6TaOZwNxgM9hnClpeLiTBJZlXF
X-Proofpoint-ORIG-GUID: F7J1qc6TaOZwNxgM9hnClpeLiTBJZlXF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020085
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gary Zancanelli <quic_gzancane@quicinc.com>

See https://www.sifive.com/cores/automotive-s7-ad for more details.

We are using this cpu internally at Qualcomm. After a conversation with
SiFive folks, we publish this in case it might interest upstream.

Acked-by: Alistair Francis <alistair.francis@wdc.com>
Signed-off-by: Gary Zancanelli <quic_gzancane@quicinc.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 target/riscv/cpu-qom.h |  1 +
 target/riscv/cpu.c     | 24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/target/riscv/cpu-qom.h b/target/riscv/cpu-qom.h
index 61234842e3c..0aa38544094 100644
--- a/target/riscv/cpu-qom.h
+++ b/target/riscv/cpu-qom.h
@@ -49,6 +49,7 @@
 #define TYPE_RISCV_CPU_SIFIVE_E31       RISCV_CPU_TYPE_NAME("sifive-e31")
 #define TYPE_RISCV_CPU_SIFIVE_E34       RISCV_CPU_TYPE_NAME("sifive-e34")
 #define TYPE_RISCV_CPU_SIFIVE_E51       RISCV_CPU_TYPE_NAME("sifive-e51")
+#define TYPE_RISCV_CPU_SIFIVE_S7_AD     RISCV_CPU_TYPE_NAME("sifive-s7-ad")
 #define TYPE_RISCV_CPU_SIFIVE_U         RISCV_CPU_TYPE_NAME("sifive-u")
 #define TYPE_RISCV_CPU_SIFIVE_U34       RISCV_CPU_TYPE_NAME("sifive-u34")
 #define TYPE_RISCV_CPU_SIFIVE_U54       RISCV_CPU_TYPE_NAME("sifive-u54")
diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 15c27f4ce46..87b15692326 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -3608,6 +3608,30 @@ static const TypeInfo riscv_cpu_type_infos[] = {
         .misa_mxl_max = MXL_RV64
     ),
 
+    DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_S7_AD, TYPE_RISCV_VENDOR_CPU,
+        .misa_mxl_max = MXL_RV64,
+        .misa_ext = RVI | RVM | RVA | RVC | RVS | RVU,
+        .priv_spec = PRIV_VERSION_1_12_0,
+
+        .cfg.mmu = true,
+        .cfg.ext_zifencei = true,
+        .cfg.ext_zicsr = true,
+        .cfg.pmp = true,
+        .cfg.pmp_regions = 8,
+        .cfg.ext_zihintpause = true,
+        .cfg.ext_zba = true,
+        .cfg.ext_zbb = true,
+        .cfg.ext_zkt = true,
+        .cfg.ext_sscofpmf = true,
+        .cfg.ext_svadu = false,
+        .cfg.pmu_mask = MAKE_64BIT_MASK(3, 29),
+        .cfg.max_satp_mode = VM_1_10_MBARE,
+
+        .cfg.mvendorid = 0x489,
+        .cfg.marchid = UINT64_C(0x8000000000000d07),
+        .cfg.mimpid = UINT64_C(0x0a231123),
+    ),
+
     DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_U54, TYPE_RISCV_CPU_SIFIVE_U,
         .misa_mxl_max = MXL_RV64,
     ),
-- 
2.43.0


