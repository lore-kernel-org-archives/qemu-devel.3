Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A911606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=YECEtD+Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeAqZ-00046N-1p; Thu, 17 Dec 2026 07:44:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeAqW-00045a-9e
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 07:44:32 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeAqU-0007O7-74
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 07:44:32 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f53bb01f69so4212365ad.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 04:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1797511468; x=1798116268; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=e1Y6lAt95gftXJYEzQjS2iaEuUy28oTaCeJHycpZAaE=;
 b=YECEtD+YRTHebg+lOuuRzb8mkMwQILPgzIUGjQJcJ+01zNwGk6dKERznOFBzECxS22
 6QmHS2HJTw1KvOMCLDe1Lis0EwNolrrGYIA2kOadeq9T2UrgmF8IYppC76WXrnep2+Ns
 /2O+knzdllaHtzXWZnSZD3BecQaL1mh9WNpEks3sooUKTWCoQZFRKNmg+EjvL7rCuNgb
 WC3N2hqwH1rCw53WAl/xJwKaSL/75JF+zD5yibR79SjCsZLl6po7TBEU704bV4hdtJXt
 Z4cV/+XTsGVl4HxansqiMHC1tAQpgVmvht831A/GcxXDNOKglOajimnDm1x9xH0zZh/E
 qVVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797511468; x=1798116268;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e1Y6lAt95gftXJYEzQjS2iaEuUy28oTaCeJHycpZAaE=;
 b=btFE9uMHw3YGm5DKOuc/v6TuD+BHBD6Ip5MRWUuN78pBPrrXkhtaVTGE5baRQUNq9i
 aYANLd7AE4Ee6FzG2wI64jVAlUrOVKAr4/WQk+2LZF2Ngp23snS+INqYODhQ+IH1tTmw
 lL9Zqwd9iTgDezRCmjWk+ul3kOfG37vQSuopHuZZrkRHsd2BM7mZFtlI4nSSXFmIkd2h
 esKX2MbzWJBTKjKxVUDiZ/hHObcYL8zWjKGp3pP191hzvPdYBifGlo0xdK9uzmC/cECf
 u0R2qE6Tt5Y6PkXm2Y/Nl3amBGmOtuKlmiPW9iX/87JN3pf95uA98tROxAEllbnB1WAK
 UuHA==
X-Gm-Message-State: AB4q+uH1/w6Ack+7slqypdjoEVAxq+SJMeU8n3hGVHRZqBmzTseoyNob
 7y+5gLLxrNNYxGclLus8BXAjVca6vglt9HdpIPOdACJN8UZ0QOR+1M5BpoQVouYI830DfB64Vce
 5fkK35bFzUg==
X-Gm-Gg: AZFdTZdUA1+NbgjbLgiNDj673I4irqpltiNxNc9c46kEQx2/U3ee9rw6MKB9Pgwp24k
 p/Fcv+8Y/DEgnJrMN87jiOw1HLgdOm24Htetlgw3DzdeyVSxiCRygZN+/0452AmWtBZCGnsLxcw
 gzr3EBdfDMqWe+uUYRq4bsz08AoUbjg1UMyDa2lHi/gB/CTO23qcLlJCa+oW9s25CzhkyaUCViZ
 cowhUxDYSFIK4+UdhHdqBT1qFEuNNsUdaHzlf/fUIKuruCaCx1mImda8TMzq6gQtFlwQjQkTcCQ
 hoXysPRF3D6I0vls97DcoIlGuVkVGlceirG37pttmj6r0f+1RIPyChjI+hTgzv9WEg2mPe4QBq1
 m0OXPBICWNZ5bCiqlUdfe5Bd6CqOxQ7TtxLN5aUHBCCUxBQbSbjzUPvrDcqm4jDgnN1Bd7n5kOi
 QhQLVS+xe4MM/TgvVL+bu6vBRFnqgXp+oSZV6rGRZJMpq/nMFU6hgAlWhWtn06v5ywpDGkKSeSG
 ZjJct4gXjk6q6mx0W8MMKXHqDMIULmC2ufoYFWoZpcYnbhBq85d0o49Nb2vZ79ERgsW0ZY6YYNS
 rMIRAU2uUBuA5UktL/WriFXUKkQcTvMSscDDC+2HgmQUV3GrpIlmcRmFwn4S4ddhsXsenFgJ+CU
 ozerKS/80AsaDYJt2acAA/CQ5VUtT+xXMPGPeqzYJDz1/NpukYzintjM6Cw==
X-Received: by 2002:a17:902:e948:b0:2ed:1b26:2bf2 with SMTP id
 d9443c01a7336-2f5488803famr21352795ad.3.1797511467809; 
 Thu, 17 Dec 2026 04:44:27 -0800 (PST)
Received: from lpt10xe10.. ([45.249.9.114]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9cad1sm74892255ad.48.2026.12.17.04.44.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:44:27 -0800 (PST)
From: irtaza-10x <irtaza.hyder@10xengineers.ai>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, palmer@dabbelt.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 irtaza-10x <irtaza.hyder@10xengineers.ai>
Subject: [PATCH 0/2] hw/intc/riscv_aplic: zero APLIC sourcecfg[i] and
 target[i] reserved fields
Date: Thu, 17 Dec 2026 17:43:49 +0500
Message-Id: <20261217124351.502357-1-irtaza.hyder@10xengineers.ai>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=irtaza.hyder@10xengineers.ai; helo=mail-pl1-x636.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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

-- 
2.34.1


