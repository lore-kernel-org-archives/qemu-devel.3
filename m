Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B541606A32C
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 08:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T332VXG6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcemX-00049K-O9; Sun, 13 Dec 2026 03:18:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daviolimen2007@gmail.com>)
 id 1xcemV-00048m-TZ
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 03:18:07 -0500
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daviolimen2007@gmail.com>)
 id 1xcemU-00028Z-Aj
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 03:18:07 -0500
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-1b5d5f9938cso1589996c88.1
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 00:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797149884; x=1797754684; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Bm/yoYOr22uRO2YLjw8361eMDw7V8vJ+RTRRH54SGHs=;
 b=T332VXG6kQSNiM8wPxgdfLptJPEyNJBw/3VStqB20KDLtzoXHWvMX+/QPzwpEz+WMn
 gYZDEAjHfBIq6j5In1tI6vqKTqj8ymz/v0eruscvJmkR3D6AK0KX+mzNbZzL4V7Gi0Rn
 PMzYF0Mq665x4zl2+u8TLvQm3DbW1g7bhayBTdOqv+BKEnMeW3d+iEQUZugWLPsMe7dd
 TPa3M46TYQ0gQJv15zm7oB4TKKN31Hz9AJCPcc+D8xQHY12sPjyVWEih5Pt0QpULNf3r
 EsB3LcycNxxwM6kCSBN+hiF/DFb7q6Y4oAyD3Gi2YoBCMMCfO15LpV5R3X75Rmukb09K
 GIig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797149884; x=1797754684;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Bm/yoYOr22uRO2YLjw8361eMDw7V8vJ+RTRRH54SGHs=;
 b=X8/OLIwsavFs5UCyIsbZ0eZP/0iolqEeBjz0ipwVFtVx/1hH2LNXQm12S5f6ayXuT6
 GE18tOdNt5V8AWt1eEYYWW8rkVjZhK0AuS4gloyvbtA5eFdG26qgkMrReIKHcdrl+uJW
 lVZhLUrItIB4TLPc7gDnXAaGFOf47SgwvKYrhYRiA8tL8CZQVrsQwZfm+I1mdDlN86Zt
 tePJrVgwJIJGJOS0gxToBKaEgwIpY5m+rf8GJ1wpWRlbZv1KfnmLwpegkXYFZjEmUu24
 U1lhANBgjPlWKR1XKbvB/UuXGz3T4SMB7ECccZNHBlxt6QTTlQ5+/xjCiseefcMiwEFo
 gnCg==
X-Gm-Message-State: APuU4Z90KM1d3qToxRo6y9B9jeXq5rVhzFgLHGr7/4oIQc2YcIjukJlu
 oIkiQRAlYm1axFVz/sVd/qmSNV/lttoD3o/wrrKcobMCv04Elld/JDDMuEhUj45E
X-Gm-Gg: AZFdTZeBNeWc8zmysb3oxnddAuE7Wr9nzTGfhA285aQsOpIdIIxAD7L3unDYrLL+pnO
 VHXkKuLh6o8vccw4/shTE8fiwIKrN14JOPN8ILpP41NDR8CUvbXSiNQVhJOrA8jpX45xtsbXcK2
 VHRldCqMeDsXHSw322xZQ5tQBj3MCer652kpkvRO5E6Sn0Q6YqD69aKLQMISivyGTdDtNeTrgul
 CAEgOhwHW/74wWkeOz+VsaBj/DykkKpQOo6/wZ7T2BxFDXs7mJBjbkLFrkdtFG0TZrMgFp8G/z6
 hLe31p3S+S/YPejUODJ2COwujua9jWlJm9DABmSSHvslBP19exMmSEyjg2DC5NdjKSM3miVdVV/
 TVpA8oCnAo1OFasHJR9+7M+pahBHA82qB3xfoLOR3CjodYx3KjgRC9ROBEGNQHcza5xBF23x3+B
 j1/oN+CO9vlHbZahI/FWjm9f/3pHW07m7A8179L89g2GUyY8RYU847Y36DBwOv1joxD+rs75zMY
 8YCdIjXcHOILfSx/kjryL+0VwiIVeh10V/axTy3HGKx58UEGN+Go9XWuU/P7lhacMGhovZo6TKZ
 1NrG1z/wqFnZYdHjQ5a8B9QADO7CsA==
X-Received: by 2002:a05:7022:294:20b0:1b6:2172:da7b with SMTP id
 a92af1059eb24-1b621ba29f8mr2558796c88.36.1797149884202; 
 Sun, 13 Dec 2026 00:18:04 -0800 (PST)
Received: from laptop ([2804:18:588c:aa8a:c53e:3a9c:d4b5:58ed])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b62f33632fsm3857362c88.4.2026.12.13.00.18.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 00:18:03 -0800 (PST)
From: =?UTF-8?q?Davi=20de=20Oliveira=20Mendon=C3=A7a?=
 <daviolimen2007@gmail.com>
To: qemu-devel@nongnu.org
Cc: alistair.francis@wdc.com, palmer@dabbelt.com, qemu-riscv@nongnu.org,
 =?UTF-8?q?Davi=20de=20Oliveira=20Mendon=C3=A7a?= <daviolimen2007@gmail.com>
Subject: [PATCH 0/2] hw/intc/sifive_plic: Ignore completion when interrupt
 source is disabled
Date: Sun, 13 Dec 2026 05:17:52 -0300
Message-ID: <20261213081755.306813-1-daviolimen2007@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122b;
 envelope-from=daviolimen2007@gmail.com; helo=mail-dl1-x122b.google.com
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

The SiFive PLIC model currently accepts interrupt completion writes
even when the corresponding interrupt source is disabled for the target
context. This contradicts the RISC-V PLIC specification, which states on
Chapter 9 (Interrupt Completion):

"If the completion ID does not match an interrupt source that is
currently enabled for the target, the completion is silently ignored"

The goal of this series is to solve this with a simple check before
the completion write and a test to avoid this from happening again
in the future.

Davi de Oliveira Mendonça (2):
  hw/intc/sifive_plic: Ignore completion when interrupt source is
    disabled
  tests/qtest/sifive-plic-test: Test for PLIC completion write
    consistency

 MAINTAINERS                    |   1 +
 hw/intc/sifive_plic.c          |   9 ++-
 tests/qtest/meson.build        |   4 +-
 tests/qtest/sifive-plic-test.c | 113 +++++++++++++++++++++++++++++++++
 4 files changed, 125 insertions(+), 2 deletions(-)
 create mode 100644 tests/qtest/sifive-plic-test.c

-- 
2.56.1


