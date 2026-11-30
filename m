Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 349CA606A335
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XmNqEeOv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXti8-0006xh-Og; Mon, 30 Nov 2026 00:13:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXti5-0006xB-Hq
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:13:53 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXti3-00020Q-QO
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:13:53 -0500
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-cdb9f760337so5296645a12.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 21:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796015630; x=1796620430; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=r8sFZwOy28FN7Rpeh4E0t+r3r8d9UsMd+Qmd0xeHlL4=;
 b=XmNqEeOvTrqaRgOutcAw+NBUIahV5chqiobCndjlRhIVIRRUoWuMBxW2XgwO1QsOGV
 1bWqYS2ZsE51V8vlovIxoTT7Imm4QlQtdB8y4ns7cRP9wX+JXsCoO0/6RB9fib67nKuo
 4ED/4fCoSnLfd8mgBjg5DxvRDspg5M/I6wj31bdqzhQay2PRjNGZWLYuFhP3p4dJIsGe
 JyvLZ5eGPp4SRJGO+Dy1HfuFjAjS4+L/FcllP9o9abyCLQsced+Z6oQa609kg4cc2M7M
 tANgSJErAXnRzD0c9PtKnKYJw3CYKLI+D/HTzbltMzkzek/HylZs3sUqk3d7i1jB0Iim
 ocxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796015630; x=1796620430;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=r8sFZwOy28FN7Rpeh4E0t+r3r8d9UsMd+Qmd0xeHlL4=;
 b=llV3FC1K2ykOPlNP0nyjygfWGS5ildPhINrM1Fujt9L8hCd3Es++TwiOU/b7gztA5P
 czBafQr7z0neHaG5+Fb1g1/MM9JgdE9LanS9fJvF3gerDSZ7HtoFxgAQmiZTpIvNSYyb
 DeYJu4PKU9bmoq4w5XZCxoN8ZfjaBsUEOGQ2R3kUIr76BDdLCI6YO/dqpat9A6RexqOn
 5BA1cu7jZYCD5O37C/rlbUh9Ru14AzhYrHUOwzckyUhE13M0VchWfRscXWYqgCYScpdk
 0aWhfvBvkzZSnmZfE7tVDKB4Yb2dz+h+UhumpC2Bd1JJ7W7QDkslJWmKtm2g7xYuC4cI
 rgQg==
X-Gm-Message-State: APuU4Z9SmP4EkBATpwc+yprd4v64OGgOGh228JGZoRa4KO6qWTpkBNU0
 xVliYAuQN/XdHBneyWAkn40Ii5VR62bT92agIeoJ0mNKYxz1lHc3ViAJ
X-Gm-Gg: AZFdTZeBxJZNYUib7cFm0tmgWgWBr1l7KsvU1S2C8VbNpEJhFaVO3OKdBjvbrljKc6c
 Kjb4owRJjxGCMIsF5sAG+wcUCMMv2Log4jyzbrOkmzP7TM7dFq+gykJe2L1Pj3P1/RWoW/yelTG
 dSWkw7NyxR732jc99Uj+oLexRa8xAM0hp9akjKLeg356GVFOdsgau5BjUKSoZvgUW3PRFnBRp8f
 uYEQ4hfaPnMXUeE36gI50URLSgBOJHOO9wQOqpMSCLgbHm+UzS1kL/PJGNAvSkXG9oB6zGe/NOy
 qkv3QaBVruMfnGNk5KrLf5qvqxBE1LLfwvh5+KqOfYjWr8AnZbuR1MwweZdSztxNcJXl9UvmyCT
 cvo2Ny0mWLIWpUoNKal5U8/oQkL1xlhOZcvE1GRvjnn95WvWHeEqBnBj+tS07t68yRuYK0II0Zx
 EI1SEkwjokKtIOGLSh00kecDSl5bXjQiFp+2iEzcNU7tz9feVWwIYqpfmb5MR9x/FnF+stlrnUv
 GxwUlZisPJnHndYyeeQ5+To1Rlc32Kb/aE6DRxa9Pb8i6BXGmuYmdrZ/CjSlEAXtrfPMWbFCI/g
 8l/mUBVCOD4rpywHm83+EF8Frr+vi1Kj3FWjkCGZ8oB+kzEHurjOKngRwEFvXv+o1/qz/FJ7nLQ
 tJ2536NI8i94LlJuJvwUryDuqtKOoQ/Y=
X-Received: by 2002:a17:90b:5350:b0:3b3:b414:9aaf with SMTP id
 98e67ed59e1d1-3b41c93b4admr20841487a91.27.1796015629931; 
 Sun, 29 Nov 2026 21:13:49 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41adcafe0sm53353774a91.16.2026.11.29.21.13.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 21:13:49 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/9] hw/scsi: Convert remaining SCSI devices to Resettable
 interface
Date: Mon, 30 Nov 2026 05:13:47 +0000
Message-Id: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrA0kapR6FenCxL91SrGSSUUQ7
 27U5bd4byNBYAi12UYBCwv/pgSTZ+THfnpD8ZBMhS5qY0qtxAurAEGMvftCVfbhB9PYRltHqZo
 DXrxex+55W/7uAx/PDe37AdC8LclzAAAA
X-Change-ID: 20261130-scsi-resettable-459cd175705b
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, qemu-block@nongnu.org, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series converts the remaining SCSI host adapter and device models
in hw/scsi/ (esp-pci, esp, lasi_ncr710, lsi53c895a, megasas, mptsas,
scsi-disk, scsi-generic, and vmw_pvscsi) from the deprecated
device_class_set_legacy_reset() to the three-phase ResettableClass
interface.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (9):
      hw/scsi/esp-pci: Convert to Resettable interface
      hw/scsi/esp: Convert to Resettable interface
      hw/scsi/lasi_ncr710: Convert to Resettable interface
      hw/scsi/lsi53c895a: Convert to Resettable interface
      hw/scsi/megasas: Convert to Resettable interface
      hw/scsi/mptsas: Convert to Resettable interface
      hw/scsi/scsi-disk: Convert to Resettable interface
      hw/scsi/scsi-generic: Convert to Resettable interface
      hw/scsi/vmw_pvscsi: Convert to Resettable interface

 hw/scsi/esp-pci.c      | 8 +++++---
 hw/scsi/esp.c          | 8 +++++---
 hw/scsi/lasi_ncr710.c  | 8 +++++---
 hw/scsi/lsi53c895a.c   | 8 +++++---
 hw/scsi/megasas.c      | 8 +++++---
 hw/scsi/mptsas.c       | 8 +++++---
 hw/scsi/scsi-disk.c    | 8 +++++---
 hw/scsi/scsi-generic.c | 8 +++++---
 hw/scsi/vmw_pvscsi.c   | 9 +++++----
 9 files changed, 45 insertions(+), 28 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-scsi-resettable-459cd175705b

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


