Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C38606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Lq4cNBxO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQLD-0004gT-TE; Tue, 01 Dec 2026 11:04:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJe-0008Mi-Se
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:53 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJd-0005Zu-DS
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:50 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2efe591a1f6so38850385ad.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140967; x=1796745767; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FZK/uebkM5pyf8MsTjyvlu/EENd8GP/+cZtOGnkw+7Q=;
 b=Lq4cNBxOzMT7FwxYeEF/EzJ/VcBWUS3LlWrZOhouBSn1bDOjEzKttW+p+iTGKjAkQZ
 WQWOAXY3CyONM3QginlFsirUhgrD9+ooMCX9Tl4TMLpqRpM7VoSOVpfM94FLLHEFCyvP
 8GKlHTjuQlUYmiqMUcnLMZFzGVI8suko/R6I3Y+nlNuPDKulpOPREEu4KidgQaYgM4sM
 q/zyntayHQbXmo7bOeGU8usjyK3Qkl1IAkMnW1FulBGJQ9qkTBT0l7uEiknIxDhsWdXj
 5JlJBMir7EeuFwXkgrgl2jvPTgzSDjqsJb1AKPJtkcslJV8OE0vv6IKusyLJRJF2jKOC
 zBjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140967; x=1796745767;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FZK/uebkM5pyf8MsTjyvlu/EENd8GP/+cZtOGnkw+7Q=;
 b=s8Z4WVrbkeP09dZDAv4ZnMLAjUd4LuYEUkLcL5nTvDk/CgZAarj+H4Kq1CmT61VvCk
 f++k4l9zbAP3pNwruqqQ9hnVpc33NmruUlmlKfHkE7KblDlquJWn43J4uqiSyrg2QmFu
 dKMdtfHumXL8ewp3EZ3nQsSdDJw2NjBufjy3JIhIhZutl+nqdE0qiRixFUcAL78cezvq
 cGe8boDXHQyLGGq8CCQY0BcIKv1b3dEzkQyqxRj0bvAUSVv4nkh+xZsS6aL2sq7CKMqM
 DeGeaZjm4h4cM99+nJqJCuR4B5EDdL7DiSkA+wdPfWHHxo9TBDnlWNW4Fnd5/e2dJ2TO
 X1WQ==
X-Gm-Message-State: APuU4Z9Pn9Q8cZt9m52t2x7tmcy4vJ7Lgk/NvgYUgxwCzE5ZlDVxGNPw
 ackpNabAPsdUnrjseFs1xKODWTEOMduBbJuP9Oco0NQaAv4LG4xd347Zcfb82lAs14mc2Ejqd9b
 u6UY5FGb3cPuE/2xa6DRzbnvjJsnfo+YI7ddMO6L0QtaM7oCs2d+dVaF/mTgs5UhIqnFuRmTjD3
 ix4zCXSvjCMd8XX/5eW7LSZ/z5wFVMNDTQTebj3nU=
X-Gm-Gg: AZFdTZd4pcvGPVmvUK6k99WeUNyUMikWF5bncgB5HJijA4mKvaCud7b7OK9veXStfUt
 gfAemKToueHwE08yGjvK8Zh5TzOMcd+CuOF/1+/72W2XYfPNKc5XSE0PowD7dYw/aiNqwLx9UA+
 r5sdcOVMETJm/dX8cnhUT7XhPm/AE+9gw0VvxObmvLL1HNjSRnLEb0uYalJx7z/Zmfvjp0dmOmw
 rQWejVWyfZm8ZZK16kFw5abHrW6BipCp8gALjIUnEAyaX5jRWZ4I1Yim5dALQyu/W48aP3icNYf
 JZz31QyqQpwdy63mvMOYuBViiTl0GxrgioyyWHFCAhNdfdl4lR1ZkMlgsfObMAdIrvbEQuG4Jts
 HviU2KxVWlqhlZLnMqt+PVbcBJTxbdHZwZNLX8gfioqZbesYdQs+/oZwY1QrZMKvTX7ce5u9JIT
 0tkBlteex1JICki6zBvlXPrDmSr7ySrGr2hgGLZBc+yfBibiKNwBCr7MsLdAlXmU4VP6bNHjQ+K
 90fmzynzpI6dJNlxHDqjPuADVCSfo9frY6AuoGazExFLhYyFTxPgeXqSZGSCOSNuKZ0w0WZdoh6
 bGKifA1ntcJxaB3Fx0nLLJv1OMN7Bi33O799GWmfDxjnp1vMROO8UGfoe4z8fcMLpNxXfu0vfDW
 hwRRaeXRDJ+B43XWUksR+NB3YeXLm3wcSepOnqyLWiuQGmgNhDa9ifveywLBvxi9X0FglaomtI6
 ZUKlybausWf8KacpUEmlSw32kj83Xo3doJ5wk=
X-Received: by 2002:a17:902:db11:b0:2e5:54c6:e5c9 with SMTP id
 d9443c01a7336-2f03ef870c8mr394601425ad.2.1796140966859; 
 Tue, 01 Dec 2026 08:02:46 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:46 -0800 (PST)
From: Max Chou <max.chou@sifive.com>
To: qemu-devel@nongnu.org,
	qemu-riscv@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH v1 31/38] target/riscv: Add implied rules for Zvfqwbdota8f
 extension
Date: Wed,  2 Dec 2026 00:00:51 +0800
Message-ID: <20261201160100.1911581-32-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x629.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add implied rules to enable the implied extensions of Zvfqwbdota8f
extension recursively.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 2e1fcd3d1ba..085f3c1e986 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -2915,6 +2915,15 @@ static RISCVCPUImpliedExtsRule ZVFQWDOTA8F_IMPLIED = {
     },
 };
 
+static RISCVCPUImpliedExtsRule ZVFQWBDOTA8F_IMPLIED = {
+    .ext = CPU_CFG_OFFSET(ext_zvfqwbdota8f),
+    .implied_multi_exts = {
+        CPU_CFG_OFFSET(ext_zve32f),
+
+        RISCV_IMPLIED_EXTS_RULE_END
+    },
+};
+
 static RISCVCPUImpliedExtsRule ZVFWBDOTA16BF_IMPLIED = {
     .ext = CPU_CFG_OFFSET(ext_zvfwbdota16bf),
     .implied_multi_exts = {
@@ -3148,6 +3157,7 @@ RISCVCPUImpliedExtsRule *riscv_multi_ext_implied_rules[] = {
     &ZVFBFWMA_IMPLIED,
     &ZVFH_IMPLIED,
     &ZVFHMIN_IMPLIED,
+    &ZVFQWBDOTA8F_IMPLIED,
     &ZVFQWDOTA8F_IMPLIED,
     &ZVFWBDOTA16BF_IMPLIED,
     &ZVFWDOTA16BF_IMPLIED,
-- 
2.43.0


