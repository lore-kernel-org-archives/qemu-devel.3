Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1996606A327
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mn/rPx9Q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdO2m-0002qm-3C; Tue, 15 Dec 2026 03:37:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scherer.simon89@gmail.com>)
 id 1xdO2k-0002qO-Ap
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 03:37:54 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <scherer.simon89@gmail.com>)
 id 1xdO2i-0005qj-J0
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 03:37:54 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so4809405e9.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 00:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797323871; x=1797928671; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=z+j3VhiBtipUj5DBW9855TNlqlLKxLViIgk/pjLhnOw=;
 b=mn/rPx9Qc2pCKp7+BVttDRQob2fMPvySmRz5gCprQNOmPf7OqC78QfsPjA3ZvtAhz/
 cN45ugGZmiDi9nfYyWtjr/h/eimP4kujkFTh4RpsoDoWnmePUUxTEwRHHWUjMMgKS3G4
 Evt9Df8aCWRQRYGIRpxniETAHWTgk7NWQYGE8XqPkCMjjIGWsh/eNOqBT4skP6FZHFG1
 duCq3zYJURMRBx5NoBe0cKymVgnToRBLIO/A4vT1SnTE55wjeAmIgkomm+pir1zFf53B
 xvCr8A1torkjiwEtx4YNuxd3Ixvaqs3xwXbPSh9ulNDQZ6Nmi2RqupkYoK6aYu8mjHcp
 EAYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797323871; x=1797928671;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z+j3VhiBtipUj5DBW9855TNlqlLKxLViIgk/pjLhnOw=;
 b=S8O46RmZsUZezdTgBoMfGoQ4e4Sa8H9NQTNtL4l0G0wIqKEcZnEOCjCo85fyev3Yvv
 XVnQELv4G7L86jkWUk455NN/fD0YoK+WPBbBWPfIpe+4wOUtI2nOxc9oNxxkjZlGpvzj
 ajfICo4bfQ1Y3SFT/dN47wHIX60chvW3uVFGzwW0bhEvS38qzuS/Qtzu4ks5fwHew4IU
 TlVnbqWLpABDs8eoNXzgUpVpymHmQJowGQvHSMXbxHriOPueFXN1lxekvFALQBWBmxzR
 aKR0Qea9Aw6BJBykPv8X2X7E2DWaGYRM05aZwODr0LfL+1B0jOI+ZGdV4syfU+GyFPXg
 KYFg==
X-Gm-Message-State: APuU4Z+tpq5iv44cO0ctu1GlwMyufaLq6Ig/cd5+jMV7VhgHvgQmzaws
 Z/onvokayR+Cnn3YvmxvlyUkdcIUbgIsz48+NLrnqQtSwo/0Ob5/MwJc4f0AeQB3xiA=
X-Gm-Gg: AZFdTZdionUI+mn1tCRFfYi1poE3MuefOEU1bR5uZM0sKOksu4RGsqKW5LcNNU0btiZ
 YyecFQrP7G9D/kfYpWf1LbTY2uuVmMHY8+qKl3Wu8xIyTqn+He0EG5YhZ04FN/sJk3gPPZIIDGp
 Cwx92paKgIlguLJXWRp2J1LFZaHjlM0uVZdIlelyCX4rt3Fw7Wax/o/XZJB50pPCgjhA2+QcZtJ
 zxPl2p0/QPxipcSwkCCZi6dvEp9FAfuqHhjbh2RuiP8v5n6DoumhxppD8/xgLywWcPu2Sd+fi+A
 fTu7XsxrKyKn8KN9c3yXg8lIcg2aDCWx6gUbyYdNX3m0IqmA/DZr5F1Vy9GfLtxAV01TWNu1b4s
 7FNrmTL95Im4GcBVy3ieFwdyuMr3haV8B84ddTn7NiW3eqACmM+zlb0nG+qVSIq3Ql71QaaHl0T
 NGURpWRityZWLLxx0bld6dqfYujOnFtU2oCPyfbPNfRTcWFbEpH7kSwa5g3wMqAd0J5FeUKO2JU
 KoFcJQJaXe5qTLpJwflbWvp4zaqRNYQ7Rs9aY/lo+Fmkc8ygRWGEPS6j3f1oPQe+CgUcvFFfRTT
 zw0NX7WaNhUs07rmt3w2VriUPqrt/KUIXKRbVIMspFqEbHagyOD1engwO3Y32taEgOTshdHRJ2q
 zPk8UxQbe3Gs3p35SZvuTqrO6Jz/vobwMyAZdl3zuLm0gAhff0+CeqTsaPP1bi+ZI6Siw4iyEqs
 7JUvG90AMMp1yk1YdSpZzf66+wx5ipFdoe29nwgQhy2Tj/Ik59qQFJfK4=
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id
 5b1f17b1804b1-4bc368171bdmr175493345e9.1.1797323870638; 
 Tue, 15 Dec 2026 00:37:50 -0800 (PST)
Received: from ipn165.tugraz.at (tug-swl-g15.tugraz.at. [129.27.238.15])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95ae5fbabsm2127559f8f.1.2026.12.15.00.37.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 00:37:50 -0800 (PST)
From: Simon Scherer <scherer.simon89@gmail.com>
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com, richard.henderson@linaro.org,
 Simon Scherer <scherer.simon89@gmail.com>
Subject: [PATCH v3 0/3] target/i386: BSR/BSF and x87/MMX fixes
Date: Tue, 15 Dec 2026 09:37:34 +0100
Message-ID: <20261215083738.67614-1-scherer.simon89@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=scherer.simon89@gmail.com; helo=mail-wm1-x32f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a resend of three independent target/i386 TCG fixes that I
posted separately in August/September and have not been picked up yet,
rebased onto current master and collected into one series.

Patch 1 fixes BSR/BSF clearing the upper 32 bits of the destination
when the 32-bit source is zero in 64-bit mode. Real Intel and AMD
hardware leaves the whole register unchanged.  Since the previous
version, ecc64b9d95a ("target/i386/tcg: use standard operand order for
BSF and BSR") switched these entries to X86_OP_ENTRY2, so the fix is now
just G,v -> G,d64 on the BSF/BSR entries; E stays v with zextT1.

Patch 2 makes MMX register writes set the aliased x87 exponent bits to
all ones.  It already carries Richard's Reviewed-by from v2.

Patch 3 stops CVTPI2PS/CVTPI2PD with a memory operand from switching
the FPU into MMX mode.

Previous postings:
  BSR/BSF v2: https://patchew.org/QEMU/20260807170751.390792-1-scherer.simon89@gmail.com/
  MMX exponent v2: https://patchew.org/QEMU/20260813052532.22833-1-scherer.simon89@gmail.com/
  CVTPI2Px: https://patchew.org/QEMU/20260901063127.60866-1-scherer.simon89@gmail.com/

Simon Scherer (3):
  target/i386: do not zero-extend BSR/BSF dest when source is zero
  target/i386: Set aliased x87 exponent bits to all 1s for MMX register
    writes
  target/i386: Do not switch to MMX mode for CVTPI2PS/CVTPI2PD with
    memory operand

 target/i386/tcg/decode-new.c.inc | 26 ++++++++++++++++++--------
 target/i386/tcg/emit.c.inc       | 14 +++++++++++++-
 2 files changed, 31 insertions(+), 9 deletions(-)


base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
-- 
2.43.0


