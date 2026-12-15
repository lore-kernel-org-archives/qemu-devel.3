Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F0C606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XbjWnJ6b
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTLv-00049l-1X; Tue, 15 Dec 2026 09:18:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLd-000430-Qe
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:45 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLb-0005Cm-IL
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:45 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so6935095e9.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797344262; x=1797949062; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kR2FcddjNbQszS9xYNyFFApmPrF3crrVZY35TPMKRLg=;
 b=XbjWnJ6bhJ+Y56GkZyqELqZcWvt4SszKllZ3LKL4sMgTlEdkgFhA+tLmU7x2qNq+Q+
 69cYwJfDq9SEDNfMZpmS6y5Sk0yX2uQ/FlJC/dN+1jBtbqlNyhHbgurH0eDH3m4J9cI4
 0gZtEKdC1B1uRJnA7wACUu83GDJDpHmiB7DKBeU+S7Q0G3+SIH7qML3+nk2ubAkMqdRK
 05DZY3LzCnsh4jwMPMyD3ehBMuknNhTE6qJgo/ywQo6/pmEQTc2D28H4tb2putLCOA6v
 sdDUuQgMZbVJrAk69PjlKGCSiRsX+Kr+aYB4v5BltvXvYlW+xNJVYs73rhB+aYi3KBOk
 Snrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344262; x=1797949062;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kR2FcddjNbQszS9xYNyFFApmPrF3crrVZY35TPMKRLg=;
 b=Uf8oo0RYR0/D0bdVLt9oBJ5hpV7F6AwfWJmTrM9DZuWEVE8DjvF5uhwoCQG50ddhPZ
 DNjjH11maVOTcoBbG9IXvrlFG+1zyqy/FuDAB+DJ0X3imd3x7jcoes0wRuFXDitpypqK
 EKc6PJrl+JpyCXfq/SLdZOEm1SXed4RlPQZNMgaqvCjLCa53mQWxDdHr0mil0xH12RbA
 UMXKNf7p77QVqGplIbVr0DJCJawy8LN/OI+k5FmSg4xST39mEPaAPjR3l40X1c4eLI6f
 pc7M0YfRB7qgAxHe0fVbJ4Mq+3dsCdJaf249tCo5hz3s1msrsgtqDrieDDHMLS/2Eoc2
 QdXA==
X-Gm-Message-State: AB4q+uGapzA+3lO0e9QJjiGKWONVznuctdffZ2aC4f/6uZ09WIqpLkuV
 DLhvE6/i9YEKjJnHVFqlIrn1kaY4+cqcDF3BDqqt8d2JXy14BTRhH4uG2ixuLyiENr7WeO9lwHt
 9yUiepVU=
X-Gm-Gg: AZFdTZdLBTuGSiNOqb70diXgJHfzjGTc0J+Vm/faLgqEF0SWHGQgEzCoNA9EH/TrS08
 vXAJ79Yzh11ufIZkGbQzWDyAdoxqGLqpZvFTnUBY3JRf6ZfpLqqjh/zwWmV2UcMi/r9GByEgzte
 9WTmQ/ZPQEExVm7mABv/aU1ZY6ppGVrB32xml7TIktjv7/+NpHhJFEerzVHCljBt/F57dF7hBaN
 Ugial5WsP+UqX//+r0l7+YjvaABMLT9I8Pkjnxoy+n+s0WJPiL8V5Uk0P1pnkGMFIx6QiIU3h6E
 T4CObzZ5CXUjgFik7PqylJMO4iAH1a7vwY4SoDnVZJaFJrfxz/EaK8b7genq8VWORs7i3lN7I05
 w4z0sYoQvItg/6fZC4jYDyo9VHd4hvMKnGLDlrhn5+/ml53tzv+h6EjvoFiM/vhIuubCiHGg1UW
 PsTfb9njaGJGMJc7A4imKDebBUrtETpvbYB95wNd1Nm2vAVAI25PB3Hby1Irr1q7sG+bMyjgHxr
 6LfRvSUiWk1p0Os59G6ZtIpe51+Dwp63BW91TkXzBkegiVZwzmNQEQqIknzdiONzbtPFtWPaBBl
 yNnaUpWvD3iAXBYEG80D02DNeyuX8jXk9rSoCJL8aAJlEnV/y7/4NlDDplqQ3WRqKndM1shr7C2
 4PWxvsZTqJ2Yw8rAY5eVY767Mwcl/xK9iwWkrb6eYGv/qUT5NCol929zoQudQ/SecLcnNjrCj36
 gwJEZDHRHYcs+Fhus6Cb045b/cyBAYeA9aR8nHBImV1guhF2q30y8=
X-Received: by 2002:a05:600c:8b72:b0:4bd:7f96:5eff with SMTP id
 5b1f17b1804b1-4bd7f966036mr133288985e9.10.1797344261828; 
 Tue, 15 Dec 2026 06:17:41 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm53949185e9.3.2026.12.15.06.17.40
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:17:41 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH v2 05/10] hw/char/pl011: Introduce pl011_xmit()
Date: Tue, 15 Dec 2026 15:17:29 +0100
Message-ID: <20261215141734.52419-6-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x32d.google.com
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

From: Philippe Mathieu-Daudé <philmd@linaro.org>

Extract pl011_xmit() from pl011_write_txdata().
Use the FIFO to pass the single character to be transmitted.
Update flags appropriately.

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@linaro.org>
---
 hw/char/pl011.c      | 43 ++++++++++++++++++++++++++++++++++++-------
 hw/char/trace-events |  3 +++
 2 files changed, 39 insertions(+), 7 deletions(-)

diff --git a/hw/char/pl011.c b/hw/char/pl011.c
index 04b69c4a36..ba589a6d7b 100644
--- a/hw/char/pl011.c
+++ b/hw/char/pl011.c
@@ -226,6 +226,36 @@ static void pl011_loopback_tx(PL011State *s, uint32_t value)
     pl011_fifo_rx_put(s, value);
 }
 
+static void pl011_xmit(PL011State *s)
+{
+    int bytes_consumed;
+    uint8_t buf[PL011_FIFO_DEPTH];
+    uint32_t count;
+    bool emptied_fifo;
+
+    count = fifo8_num_used(&s->xmit_fifo);
+    trace_pl011_fifo_tx_xmit_used(count);
+
+    buf[0] = fifo8_pop(&s->xmit_fifo);
+    bytes_consumed = 1;
+
+    /*
+     * XXX this blocks entire thread. Rewrite to use
+     * qemu_chr_fe_write and background I/O callbacks
+     */
+    qemu_chr_fe_write_all(&s->chr, buf, bytes_consumed);
+    trace_pl011_fifo_tx_xmit_consumed(bytes_consumed);
+    s->int_level |= INT_TX;
+    s->flags &= ~PL011_FLAG_TXFF;
+
+    emptied_fifo = fifo8_is_empty(&s->xmit_fifo);
+    if (emptied_fifo) {
+        s->flags |= PL011_FLAG_TXFE;
+    }
+
+    pl011_update(s);
+}
+
 static void pl011_write_txdata(PL011State *s, uint8_t data)
 {
     if (!(s->cr & CR_UARTEN)) {
@@ -252,14 +282,13 @@ static void pl011_write_txdata(PL011State *s, uint8_t data)
                       "PL011 data written to disabled TX UART\n");
     }
 
-    /*
-     * XXX this blocks entire thread. Rewrite to use
-     * qemu_chr_fe_write and background I/O callbacks
-     */
-    qemu_chr_fe_write_all(&s->chr, &data, 1);
+    trace_pl011_fifo_tx_put(data);
     pl011_loopback_tx(s, data);
-    s->int_level |= INT_TX;
-    pl011_update(s);
+    fifo8_push(&s->xmit_fifo, data);
+    s->flags |= PL011_FLAG_TXFF;
+    s->flags &= ~PL011_FLAG_TXFE;
+
+    pl011_xmit(s);
 }
 
 static uint32_t pl011_read_rxdata(PL011State *s)
diff --git a/hw/char/trace-events b/hw/char/trace-events
index e387c8853f..449834eb59 100644
--- a/hw/char/trace-events
+++ b/hw/char/trace-events
@@ -66,6 +66,9 @@ pl011_write(uint64_t addr, uint32_t value, const char *regname) "addr 0x%03" PRI
 pl011_can_receive(uint32_t lcr, unsigned rx_fifo_used, unsigned rx_fifo_depth, unsigned rx_fifo_available) "LCR 0x%02x, RX FIFO used %u/%u, can_receive %u chars"
 pl011_fifo_rx_put(uint32_t c, unsigned read_count, unsigned rx_fifo_depth) "RX FIFO push char [0x%02x] %d/%u depth used"
 pl011_fifo_rx_full(void) "RX FIFO now full, RXFF set"
+pl011_fifo_tx_put(uint8_t byte) "TX FIFO push char [0x%02x]"
+pl011_fifo_tx_xmit_used(unsigned sent) "TX FIFO used %u chars"
+pl011_fifo_tx_xmit_consumed(unsigned sent) "TX FIFO consumed %u chars"
 pl011_baudrate_change(unsigned int baudrate, uint64_t clock, uint32_t ibrd, uint32_t fbrd) "new baudrate %u (clk: %" PRIu64 "hz, ibrd: %" PRIu32 ", fbrd: %" PRIu32 ")"
 pl011_receive(size_t size) "recv %zd chars"
 
-- 
2.54.0 (Apple Git-157)


