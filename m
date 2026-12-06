Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28ED606A32F
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 11:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kgejYdWe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaA3v-0002cA-Nc; Sun, 06 Dec 2026 06:05:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xaA3t-0002bs-SW
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 06:05:45 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xaA3r-0001MQ-2R
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 06:05:44 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso22699785e9.3
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 03:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796555138; x=1797159938; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0nmbVboKTUF4a3yamQ86MxKQALD8j+Fa0KQ9EAxDBp0=;
 b=kgejYdWeyfmPi/7H0Y/itjbJAU9LRZ7Aw1TcsnvFMmfSgc8L2AnXSt4i9fJZNdv4Ir
 tvE7+tDGlPlxDPYsRjE6Bi5+IGV/2MwoD8P5DDIi2sZzXkgsFj7jQe1Afbd14jkuTncV
 sZ22I6kD3NOMirkkAwudrkICKAC6WaP6Xhu9mdhr3oDnNTgV7EFvlfi4fOgL31TX/T/h
 xkzS9EK15sW+y5sEA0KUv5Wx7uKG6LZZ1lHoEjx8SPWzHFIhuiMSb8GLvRf5TDfCR/p3
 K5C7kQSEfrmda5aAF7Tgw3i0FXTlvD7y4wiijFnBjLng5QTI5/sYFjEMhJIJZcjPRAef
 QB0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796555138; x=1797159938;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0nmbVboKTUF4a3yamQ86MxKQALD8j+Fa0KQ9EAxDBp0=;
 b=2pYAYIflLwmz14lng6jFM4vVuFW2IAMdnj+TamfJFQlKy91MT4/0CxTzcNisSBRgwU
 717Gs8w3eV+yKIyvRKl5VasFFN7rS7GL24GRq2Hd5R6YurjwH1Z4UnHyYxL6b5H16iXR
 nhxAeg8ps2JNfBTbDGphlM7zlgPrvqsn2nHcfGR62CCnz2SvzptUTYq4F14u3WinVq5R
 eO/gd0WVkgK91PFCx9iuBBEWMHQt4a/kIljnaRH2Aa+PFVtg33DZQQ85GmStUzu7ny2E
 1/+L5UDU7x3S0i23VFRuD5FTNZF0kde7MmzClJ/RzxVO01s2amBUSnyzz1xy7ptgJr16
 TvKg==
X-Gm-Message-State: APuU4Z9gmM2SCFq+/rsFvIOG6mQp2EC7JgLNSlgMFkPPUW1lEcqTDNZH
 CC+4+4JWi6KdE/ZBZoOH/wd6+UfkNZi8VbW107iJiLI4F24rPZ8ETeO6DjRPM218yus=
X-Gm-Gg: AZFdTZc2H779avnYb1V3eegQJUJxCC8W0lv97ha+itu4CvSB1Ok9URc0ZQbF4SEx/X7
 PG0DY2biKKj8Orm+WjaDc/h3QgiC1q5Uexu3XBFXHJoLighCMVSKxKj2+5sAQy6AHdVc4cbsR/R
 GNwU1Do9U6GKCZs5ryuThK6rYyZaaE9l/Sc3uo9amzgp1D2YAJCar9+FC5LpBxBd6u4rOHc8k5N
 MAecgCXBsfdl6K4qfWBfTg5U4GWwnRwzLJyvATiwxyz5Cf3WTDZihCEcYacsIdEQOKc55yu5bNB
 OGbmvfCYCUU7lTWqhM5LZeTZVw0XR1BXW8tHQ7I6yjZRBqMvEqKVQrm7Ads+61UuEm+p4m/QDG9
 oPfjswiy3EdDbvK/YbgB8FQ32FNPfp8zFozZ20UFDZ1/sNfePCpoU9Ba0hLocZUaEdEorjyFc0E
 5AxcBX9wPqZdTKaqqGWHJLYEuGvIcpy5ci53RcoHQZt1q3rZCKgrjcgLk+BTmRhGGPt1IzmTn9X
 2N08N+BwrqNHvFtQNR49lFDBxX2rJF6yB9vDu5w4r+JOWujoUdaLptGClHhovCFwj+haOeuQ64L
 T37BFsoaoe81kFG14rLxWYa1sQ6+kCDxnzjf+jw1tzUDiAAcKw==
X-Received: by 2002:a05:600c:8b34:b0:4bb:8143:e182 with SMTP id
 5b1f17b1804b1-4bbeb8512c9mr142825215e9.5.1796555138481; 
 Sun, 06 Dec 2026 03:05:38 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2ac245sm176242735e9.13.2026.12.06.03.05.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 03:05:36 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 6C8805F834;
 Sun, 06 Dec 2026 11:05:35 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH] docs/devel: fix the escaping in the llm-usage docs
Date: Sun,  6 Dec 2026 11:05:32 +0000
Message-ID: <20261206110532.3769429-1-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x333.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The bold sections don't properly escape :ref: and ``italic`` sections
so the rendering comes out weird. Fix this by terminating the bold
section before we need the other markup and then re-instating bold
afterwards.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 docs/devel/llm-usage.rst | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/docs/devel/llm-usage.rst b/docs/devel/llm-usage.rst
index 06ff9958e4a..29a9cc52115 100644
--- a/docs/devel/llm-usage.rst
+++ b/docs/devel/llm-usage.rst
@@ -36,8 +36,8 @@ tools are as follows:
 - LLMs are allowed as a tool to write *better*, not *faster*.
 
 **For any kind of LLM usage, the expectation is that the human contributor
-shall be able to :ref:`understand and explain the changes <write_a_meaningful_commit_message>`,
-the design choices, and the rationale behind them.**
+shall be able to** :ref:`understand and explain the changes <write_a_meaningful_commit_message>`,
+**the design choices, and the rationale behind them.**
 
 .. note:: **Use of AI does not remove the need for authors to comply
           with all other requirements for contribution.**  In particular,
@@ -115,8 +115,8 @@ Commit messages for AI-assisted changes
 Whenever this policy requires disclosure of AI usage, contributing
 AI-assisted changes to QEMU requires you to certify that you followed
 the instructions in this document and in QEMU's ``AGENTS.md``.
-**To do so, include an ``AI-used-for:`` line before the
-:ref:`Signed-off-by <code-provenance>` line whenever the policy
+**To do so, include an** ``AI-used-for:`` **line before the**
+:ref:`Signed-off-by: <code-provenance>` **line whenever the policy
 requires disclosure.**
 
 By using ``AI-used-for``, a contributor identifies areas of the patch that
-- 
2.47.3


