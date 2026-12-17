Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141EF606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ogB5QZ7S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKnp-0003ym-Gf; Thu, 17 Dec 2026 18:22:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnd-0003te-AF
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:22:13 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnY-0008PM-9w
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:22:12 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4eb2bb4c578so982003f8f.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 15:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797549727; x=1798154527; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OqyQu2Fv9Em+eGVjXKj0arSVkLQJYOTreCi+6kEFl7U=;
 b=ogB5QZ7SbgaJYnXudk9zvTtph0Kz6iWkbybbGi2Twr9J9YPCZLFetqxeWbXyhNl6ZO
 abTq10tzLYTqbJ0ufwjEexlFd4fxCe3KmWKh4M5wDPcdDeggPNKAaWlvCK9pLi7hSKBk
 Bnzu2+a7cTGqnr17yPp4nDjNScFVibN04RZAz+OgmbTZW/egbko7dV8IMLson10k6fSS
 riwwKTegcd1bU+xOIypQMgwMADvuqHf7azWmq1IOwMwPternyIcV7L/yXxyNbFM5TbQW
 bIj32Bbg71SR72Iws5lI58SdC8Ra2E5MClLzlwY3OfIt9/+0MXb+UV37yvtnUyGQWGEB
 5eYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797549727; x=1798154527;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OqyQu2Fv9Em+eGVjXKj0arSVkLQJYOTreCi+6kEFl7U=;
 b=dgPJu+bw5WdoozXZoacZ8SmciOQ91nj8EVlTF3Etjs2wMOj2K10nadsMxyBu235gRe
 XlV+DBXIdYgMy3pML+HJWjHaKoi5xhXab032V4/aX/m1gl8Qj+TDDZDxA8U7PzgBy74s
 9ezGl2ogMIayklRVLaoFCFdqJAd9e7PlE9fT7liVw7Hm4XWHs6I4WAJbyawDPnUjQam0
 aISRH1v0mT9vnc2ctd2lX12TchDx1ReSrlmMRzFf+PIhZPXamjRwooEtWuS3x7S6mzti
 m5EPP/it+Y3mgkLTY8bl1sWqUkpj+df/rFmzSf8kb1dFa6NX3hrYjDN5ScpTNodVWRU2
 rTwA==
X-Gm-Message-State: AB4q+uGlw+hiYOJ4bGiWO0CvVArmV/Sc2npK49s/GUzMf4N5vIDCk3nK
 eedBfuiNyBku0RknduqDTTExzTan8hLPddL2sxUJuEgHdlQH7dhJP765qMjFVGTinGI=
X-Gm-Gg: AZFdTZfXEAFw9JXKdLEOYekJKkwVZJsDVTg6qQKZ9cdLimwoWmBp0KEuvWB1FWx1dPj
 GWNLcRjfFj6I3HfIhNJY2y4McanruLWr4gc7fVZyrh6N/qkJCFF4smExDfQOaIR6Wx2VWw6y2Uj
 ap5JD5ctxT8MRV+r7YmfDJNytqGac2+ZuIx3r61QXF6sI+QNG+YmsHMORi/3SGf3IDzRPvc6ypv
 zPXfWijD8o6ctUtPmioYsYGHjwBVcX+wtGlB1QTNapPLoeVGIok7Athe1ed22IddI12b6JXNqDm
 Iw7LtcNqbzLzkTL72boVstmBcD1tD0O5uiJWc3611TtL3yghUFGVUMfoff0RslPKNWMG9RPXc1q
 m8q+A40dVQkib2YwxQvjFy7u8EIjAFUNCY2KZQyHk8fV3ic8WIWFfxcGNgmIXW/PWLowfLsD1Lt
 zfs0XwfCS576fApqj68ggEHXEFyohN1W8xVL1NGwWwYThJocw3nsu7FanvvIkFZ4XDxmPecq/7L
 HEmh96smwwXf8ZR8lz/8NhmM4aD05BTaPcfOjGsy3+rwEyMGEQvlwhy2DxvIh9BApR60GLZA0SF
 Rc1lR6OJZ8oheHG8xJWQ05zjXFB4OUvgRV8/CUC+IuUBVRmuuA==
X-Received: by 2002:a05:6000:1a89:b0:4a3:8b21:51c1 with SMTP id
 ffacd0b85a97d-4ec1efc049emr4962395f8f.53.1797549726863; 
 Thu, 17 Dec 2026 15:22:06 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec0681b1f9sm7711978f8f.55.2026.12.17.15.22.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 15:22:05 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id D80BB5F9DA;
 Thu, 17 Dec 2026 23:22:03 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Farman <farman@linux.ibm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Bibo Mao <maobibo@loongson.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>, Cornelia Huck <cohuck@redhat.com>,
 Weiwei Li <liwei1518@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Xudong Zhang <boxzxd@gmail.com>,
 =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>,
 David Hildenbrand <david@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Song Gao <17746591750@163.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 3/9] accel/tcg: move tb lock cleanup code into tb-maint
Date: Thu, 17 Dec 2026 23:21:56 +0000
Message-ID: <20261217232203.679653-4-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217232203.679653-1-alex.bennee@linaro.org>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42c.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation for having even more clean-up to handle factor out the
clean-up code into tb-maint. While we are at it we can move the
assertion as its a NOP for user-mode anyway.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 accel/tcg/tb-internal.h |  9 +++++++++
 accel/tcg/cpu-exec.c    | 21 +++------------------
 accel/tcg/tb-maint.c    | 14 ++++++++++++++
 3 files changed, 26 insertions(+), 18 deletions(-)

diff --git a/accel/tcg/tb-internal.h b/accel/tcg/tb-internal.h
index 40439f03c3a..9c0bf2aaea5 100644
--- a/accel/tcg/tb-internal.h
+++ b/accel/tcg/tb-internal.h
@@ -47,6 +47,15 @@ void tb_unlock_pages(TranslationBlock *);
 #ifdef CONFIG_SOFTMMU
 void tb_invalidate_phys_range_fast(CPUState *cpu, ram_addr_t ram_addr,
                                    unsigned size, uintptr_t retaddr);
+
+/**
+ * tb_cleanup_page_locks() - perform page lock clean-up
+ *
+ * This should only be called when we exit the run-loop via a long
+ * jump and the normal unlocking isn't done.
+ */
+void tb_cleanup_page_locks(void);
+
 #endif /* CONFIG_SOFTMMU */
 
 bool tb_invalidate_phys_page_unwind(CPUState *cpu, tb_page_addr_t addr,
diff --git a/accel/tcg/cpu-exec.c b/accel/tcg/cpu-exec.c
index 44977014866..9b9e8d4c619 100644
--- a/accel/tcg/cpu-exec.c
+++ b/accel/tcg/cpu-exec.c
@@ -524,29 +524,14 @@ static void cpu_exec_longjmp_cleanup(CPUState *cpu)
     }
 #else
     /*
-     * For softmmu, a tlb_fill fault during translation will land here,
-     * and we need to release any page locks held.  In system mode we
-     * have one tcg_ctx per thread, so we know it was this cpu doing
-     * the translation.
-     *
-     * Alternative 1: Install a cleanup to be called via an exception
-     * handling safe longjmp.  It seems plausible that all our hosts
-     * support such a thing.  We'd have to properly register unwind info
-     * for the JIT for EH, rather that just for GDB.
-     *
-     * Alternative 2: Set and restore cpu->jmp_env in tb_gen_code to
-     * capture the cpu_loop_exit longjmp, perform the cleanup, and
-     * jump again to arrive here.
+     * For softmmu we need to release any page locks held for:
+     *  - a tlb_fill fault during translation
      */
-    if (tcg_ctx->gen_tb) {
-        tb_unlock_pages(tcg_ctx->gen_tb);
-        tcg_ctx->gen_tb = NULL;
-    }
+    tb_cleanup_page_locks();
 #endif
     if (bql_locked()) {
         bql_unlock();
     }
-    assert_no_pages_locked();
 }
 
 void cpu_exec_step_atomic(CPUState *cpu)
diff --git a/accel/tcg/tb-maint.c b/accel/tcg/tb-maint.c
index a1469cad7cf..316c3f14131 100644
--- a/accel/tcg/tb-maint.c
+++ b/accel/tcg/tb-maint.c
@@ -1237,4 +1237,18 @@ void tb_invalidate_phys_range_fast(CPUState *cpu, ram_addr_t start,
     }
 }
 
+/*
+ * In system mode we have one tcg_ctx per thread and this is only
+ * called from a vCPU run loop that has longjmp'ed out.
+ */
+
+void tb_cleanup_page_locks(void)
+{
+    if (tcg_ctx->gen_tb) {
+        tb_unlock_pages(tcg_ctx->gen_tb);
+        tcg_ctx->gen_tb = NULL;
+    }
+    assert_no_pages_locked();
+}
+
 #endif /* CONFIG_USER_ONLY */
-- 
2.47.3


