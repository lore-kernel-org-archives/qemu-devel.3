Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5AE606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AY/hX/1U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8QK-0005Dt-UL; Mon, 14 Dec 2026 10:57:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8QA-0005CD-R1
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:02 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xd8Q8-0004LH-7E
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:57:01 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so1824647f8f.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 07:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797263818; x=1797868618; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0nmbVboKTUF4a3yamQ86MxKQALD8j+Fa0KQ9EAxDBp0=;
 b=AY/hX/1UNOvxHJGdKFxwwYfSPqRZggz9AJRHWM+1H7an4Z5SuYIOKDV5IUGmd/08Fe
 q6gOM76zSBtHSoouTr5YYEuYx8C2Cj9uL2cJdx25AUc8jB+VA4wPUthQui+K2O2ooudP
 v3YkGtj/OZle0cB0OL4915/5zhFi387zp4PjmoZ+dP4oI0hr+jcr0ejuLvydjqtIhVbC
 M7L4ScbARzUIhPklUwhty1ZNmpC5iNDO/U+cKKRoinWod1yiQOkP2iPUIy0SMrb0/Nvt
 gxr7jUgbeQ1oAQp5TidV21yfcV1rHGrDCYHG5t2VlRsTOxlISXkVsqfCEBxHmC8hqajX
 OVhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797263818; x=1797868618;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0nmbVboKTUF4a3yamQ86MxKQALD8j+Fa0KQ9EAxDBp0=;
 b=AZzwPQpaJbpE3lT9IZqD4SBDDUHXaQacsBfzhRvIwRSKXj1Zpp8LF/P43HujBRLVRy
 CaH62uamAa0I7NVEixQReMusaGrAYWIVsudoNOsgXJsSYUyx+ijtdGY27ipNDLHBPqQ3
 mN2ZJ3s3OI+XzlKsDYU+N8bemWFoR0W5t3hjihNXpx+0spXU6YgFrkMQpRyhxCioGUMQ
 O3wmzKJGKUKibOkwhrSaeK1/DDKBCByXwzyJ4jiMa8ysYlksCdaVrxRxaVU1rR8Av3kS
 RkxVZ5s/Y0mBwfGjZ/OcDdWw+4CTPKTfi1XMv9LPxC3UHDj5DI59YMhvxCXdlPCsXIl9
 3w+w==
X-Gm-Message-State: AB4q+uEXIiJn1i6WpdIYeu2fElrnJFAC++WfS5ZBjxDhYet568zgmTcZ
 JhuNU7cAT/RuUG2F0XnuAndb88fjg/Ocb7nKjAKwzynrEAf7JvREuYHUM2+5Vb9MtG4=
X-Gm-Gg: AZFdTZe2hTWh7w1GY8KPoYybCv04yd6Jraq/Aqczjveek0COdicO3XFzN4TbRcUnGuu
 0z3Nt8lW9mdVIZ+lR9htbJeonMrVHkh52GIH6B65orhC5cKysIXFC9EIyIxtU5EMpIFuR73Mz+A
 uFOIwykGQfw2EZ5gItrKlbqROaVzb0xSlL6J89FkqzV3Av5afN02QJJ0x9AR5RGKQ/X6nD64W8d
 F8V/MVCNRVK1g/tcWXNN8QKKQzKG+U3lMjoh2i5zr1W/iPSdB0mfau3HLMlwnUQAQ6aZWHKgCts
 uOLw/Mj8aKfCHyQXqACjZ0o5AMlROwY+2Ox8ZBqhfB2oUboITfqipEOPijxYyzPXlGlUTVTV2kN
 XKiFdvctiOdNrXheTneqXcmiu1vFkYMcGlNENkEGkgDLgzkA2/CUisOoYGQqGZeuuALSycj9LVt
 db/84m0x11hHQ9Y/9sXUIaecliGxMYwBCRPw4xgZEcBbIMcF0D80gaZ3ld6lSEneg89bPxo7/6w
 086rccs/kBqBv4yFSuxVidtc8TIbcQI7SUBZmgzvFOZJoR6Zdnibq+xDpyI7hddHWVSizDWy3BJ
 kS8EC/of7kgW0E1RWPR0jOSQnEQDMQ==
X-Received: by 2002:a05:6000:29d9:b0:4a5:26ff:13d0 with SMTP id
 ffacd0b85a97d-4e4e69a11c0mr8106226f8f.14.1797263817987; 
 Mon, 14 Dec 2026 07:56:57 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d92a3sm12099673f8f.21.2026.12.14.07.56.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:56:56 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id C06355F93F;
 Mon, 14 Dec 2026 15:56:55 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Cleber Rosa <crosa@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 John Snow <jsnow@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH v5 1/9] docs/devel: fix the escaping in the llm-usage docs
Date: Mon, 14 Dec 2026 15:56:47 +0000
Message-ID: <20261214155655.1750115-2-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214155655.1750115-1-alex.bennee@linaro.org>
References: <20261214155655.1750115-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x430.google.com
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


