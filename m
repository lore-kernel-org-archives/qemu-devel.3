Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08834606A32F
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=e14tZ/Wm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeeTx-0007yR-DT; Fri, 18 Dec 2026 15:23:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeeTv-0007xv-Gn
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:23:11 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeeTt-0005aI-RF
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:23:11 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f4f5bf835dso17987295ad.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 12:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1797625387; x=1798230187; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=OX2nZbpyZDFk4Hp/7vDM98Plsn7qyiDS36IecOLVz3o=;
 b=e14tZ/Wmycjq/pSCVf8YnsDkA0NZJYquPRpc5K1uqJNOVqGZKjbaaSbueAgeod9dg2
 3sDg9GhZ0ll47b+KrVOayVAbnVwEQ8PeO8Qbgf0A70hTy9lj87oL3YypT5rEipeXI/p4
 L7a9zBAYv4CPk33uHGJdubCR44J+Iqf6JOc7B0nHyrkHvGZg+dropLO3k+EbFXAleRiD
 s/MqyxGTkhyQvaoNE+pusQ2iG4hIMder9ZCEoLdjK3INFHEgJlfCOwH/G9X1cvmuimpe
 1gs3TRz3NC0K9qU3fwiLbcu+ZlPRrDscF6BahgQmQWe4Rje/qghVuf+Zk81SwnEB2Rnh
 t36w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625387; x=1798230187;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OX2nZbpyZDFk4Hp/7vDM98Plsn7qyiDS36IecOLVz3o=;
 b=UVgg6lTUziJVlE4ik+6ZQNMqDrhy9/6uwpA88K9ykkmhBRePuRowEKroigogLVGwMj
 bizZawh1aC4NM5sqmGrpUDfqDzPmAScXcKsrciqv+haMTW24tKSBZF7WdQt5Dc4Xuydk
 dIMV5zFHpw+MehKH7/G7Eap44m4v+OXVLSM44eR6tfWhc2zRb6sqS7Pa9Ap9Ksim0FUQ
 +tV6s5v83jzt8/pS8VcDFw8C2FWtxlumRNbVY1nPkxLn1FUcDA/IWDIFsT4JDBIqcCZg
 1hTTTWnpwEQpBCd/UK7YeWeHhtVxEyub3jK2Ho6J8U0rVQ+h/DFWId1QFVkBGf+FjsS1
 yZDQ==
X-Gm-Message-State: AB4q+uH6OS3oiOPFjD2NhEALViVuvLqA/bfRKTo97NNpcwSXGMpvptj8
 i0fNDg5dT0EdreJbvA2qQdeamzz12PTncZEkFO89PIW8lgFlq5hdoBwuRNCRXRN/vP0Yjcuu+8s
 yUdEiv/p4sQ==
X-Gm-Gg: AZFdTZdOZm864tD85rE9Xd/NfNQEAyUI0s4hX+FAMp05bm2yN58xn0PJpRXyWIwrEVd
 tCbi8XXv1gniINtHP71VbP2z/n9l9kWrIlJDmm4SuirbIBof2sq2z3FhxaYi4g2Sg8D6khRFAXd
 KOB8ORga0V3OEso94OJBTxpcYoPMo3vxenqdi5JFHIyOFy7hQiL7M3WsNxi/vKFwTK/1Aq9EEOv
 NqYtN8iEdB+SVVoHq5TnG+1BcNl+AS8RvvxWXHmWetSGm2stfvh9oMruhJDU2kW8R6Aet2fXdvu
 SY4Jp1qbRzew22kZ+RXHTzzxpybrrxxMv0EHtGuR6+9zNxw/KYGNGG5F7hxAebiS6NuzCrZ81W9
 xq3RvSUp9bdhhy2m3cMKxa08kKnTw05E3kLOI91BI12a2OlTbo08dtxE8OlP0bZzohO6DfgjafG
 VspL3jUQLV5EDC4ktYX7U1LIHjdLIwNIN2BRzrXpGFmAWlRRG218oXuf5aIbdqndX20BtO6+j55
 kT4sajFWcj8ZPQC+Fs4Zl6guS1lSkC1Nm0e8ZNu9SHw7lQvZpiCMQ25KXfbej31oGtOxHtD6bC7
 iOE1UbKmT2W+dCnJnPWB3aPmIM3DOgZ7Cq2B3x/DV8IYAeqGxWTaZhljr0HJfkmOALozgEp58rq
 cZ/vJVftl68F6lBns2uKZHkc2z0iJtHgDT6qa91xlebpNYM9uXnCr0w534WQvraZd54aINCXzuB
 ITtlNQDBawDH8gbHA7zSngv5ZtL+1Yri6UdRxPfW1qea9ki58=
X-Received: by 2002:a17:903:b83:b0:2f0:a904:dd15 with SMTP id
 d9443c01a7336-2f56b5380b4mr31512465ad.24.1797625387147; 
 Fri, 18 Dec 2026 12:23:07 -0800 (PST)
Received: from lpt10xe10.www.tendawifi.com
 (static-host119-73-121-101.link.net.pk. [119.73.121.101])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a293cbsm100739405ad.16.2026.12.18.12.23.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:23:06 -0800 (PST)
From: irtaza-10x <irtaza.hyder@10xengineers.ai>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, palmer@dabbelt.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 irtaza-10x <irtaza.hyder@10xengineers.ai>
Subject: [PATCH v2 0/2] hw/intc/riscv_aplic: zero APLIC sourcecfg[i] and
 target[i] reserved fields
Date: Sat, 19 Dec 2026 01:22:29 +0500
Message-Id: <20261218202231.563025-1-irtaza.hyder@10xengineers.ai>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=irtaza.hyder@10xengineers.ai; helo=mail-pl1-x62e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RISC-V AIA Specification (Version 1.0, Revised 20250312) specifies
the following behavior for:

1. sourcecfg[i] (Section 4.5.2, pages 39-40):
> The SM (Source Mode) field is WARL
SM modes 2 and 3 are reserved in sourcecfg[i] (see Table 7 in AIA Spec). If
2 or 3 are written, sourcecfg.SM is instead written to Inactive (0). SM mode
0 is always supported so it makes it a logical fall back.

Fix:
When writing to sourcecfg[i] with D (bit 10) = 0, SM is set to 0
if the value[2:0] is 2 or 3.

2. target[i] (Section 4.5.16)
Section 4.5.16.1 states:
> if the domain is configured in direct delivery mode (domaincfg.DM=0),
> then register target[i] has this format:
> bits 31:18 Hart Index (WLRL)
> bits 07:00 IPRIO      (WARL)
> All other register bits are reserved and read as zero

Section 4.5.16.2 states:
> Bit 11 is reserved and reads as zero.

Writes to target[i] store reserved bits instead of zeroing them.

Fix:
If DM = 0, writing target[i] masks bits 17:8 to 0
If DM = 1, writing target[i] masks bit 11 to 0

irtaza-10x (2):
  hw/intc/riscv_aplic: constrain sourcecfg[i].SM write values
  hw/intc/riscv_aplic: zero APLIC target[i] reserved fields

 hw/intc/riscv_aplic.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

irtaza-10x (2):
  hw/intc/riscv_aplic: constrain sourcecfg[i].SM write values
  hw/intc/riscv_aplic: zero APLIC target[i] reserved fields

 hw/intc/riscv_aplic.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

-- 
2.34.1


