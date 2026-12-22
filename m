Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D05606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lvWx5JO/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9C-0004i1-Nq; Mon, 21 Dec 2026 19:54:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8R-0004dG-Ed
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:53:50 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8P-0006th-ET
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:53:46 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8e44359a6c7so115264b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900824; x=1798505624; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1YqvK9O6cSYrwfuMn6yc5Y0E9xM8XASZc3DHKwZsKog=;
 b=lvWx5JO//Vo1E8YNB87qZ6gYqJMZlYnc00YcKQ+fiJfRuDkHuGO3tDtg23kWxWt3Nc
 ApJLYIXwoXwko9azvPaJugUUfHa7wOV4rPoJ6I9H9JBRDDeWMjaczBboouBLp6+kjWPn
 ZWBYI3XswDTNoBybGlsIykkYpptXCYDKA97hkzc2z804iXEL+81YP7z3pDGuQ8AsJCBT
 qbvbQW6PjApJHIzg4CcnOvgUw0Y5vRcWzN0vVmxJ5XLefuSHUFJcP2S/IItM6ZZc8j2s
 KBRa6/05XVXNXybU1958ztfoVHyec1kVcvajHbLh2kvZX7mzbibje6lxFavjJ13tS9u2
 i7QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900824; x=1798505624;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1YqvK9O6cSYrwfuMn6yc5Y0E9xM8XASZc3DHKwZsKog=;
 b=pB+3sXl9TnmUB3IZWp89KaBBnWd3BjCAEJqdf4AmQx5pUNuiKi8e4GaPXZ/MLOgFtV
 QfGnhr127i0VwO8X7lA/Lfk46UAHr9/KLL2Rsn0ecr8xHF4hHMOIKXxY7s68RIUu6Wiq
 9Nvh6+JvHyf7AgFJ9TCYLXA8DGp8EPDCZ7itgA1qXC/KcPkG23adP/0lDl/0o3Lhdnwn
 jWgOShBNjeS7vqosLxxPUnPayovu0etzLLo1qwva0wKXYny6bnePnsUMkwsMq++8QN0T
 61Wm0KOrNulzwxq9mWBuIIecTuu1L/xnmfMG+Rm1crVoLftAazBQggt7qP85miJ2BcKE
 ligw==
X-Gm-Message-State: AB4q+uEfWmMwHjShNne+ypLCkhAZ0NN478ePI2a5ixGK4CQWGjZa7mp0
 jxfH149+znqFKwcMm5/Vj309sha4NiU/c8969ffeqhNNnkGMxmlZCFUUT8uqeBSs
X-Gm-Gg: AZFdTZdfBzdV2Ld2WzY6fYPW9rKDl2IURcy2BoNbflC5vG5Fk1ZNifVqSFs63+7Ibvc
 PtgwZ5YoyR+nLCXw19clb3hDfuC2cB+Ex9d7nlHlPsj6jZgWVi8lYf4snd8UbS9Wk36fcIWvPBo
 wt0yOQ2KD9GQbb0ZVFh7XMvzFeE/8xbSykSrAUb/sDEhf6gpAfPBa8SJHJsyed5itcGN58MeCpK
 K1eD5w571tiLaIHMQXAepSd95zj1DnDFErjGZi/TYbgBdFSAsRnFKcAkjNTvXJrY9d9vYF/2KpW
 LgdgmKttsVF8BvuOMwcTtwZZY3VtW7re/dUfv4+bIzc1eZC+o+78Ih8mrPD8oll8fT6IazXed8K
 KO0G4Q5Fe/rIU9gKKX6wC4duSH8opUwQM+xGFzbd+saIFkXAJy2FwpPXNpcjuQqm8Wtk6CJhj3J
 jAn73A44UkmDbwWCtzR3hVn3blqLrCyu73xWLTpBEOL1zNP9U2WioGMc50utIx3BL04N8eW3J6P
 uEOaN5uLpo2btx7l4LOsTLxh+yqLSnFipd3N+qveq6pelup0bi2krnALAYcs9MCpXoTb6gC68Ab
 ONixVzK6c3VTiirlHzskoQ5AotY4nMnsjJQnSoNmyIUwvzG1kd+K0oQaTLkgo3mJZrkZ
X-Received: by 2002:a05:6a00:98d:b0:8f2:3e59:6fb6 with SMTP id
 d2e1a72fcca58-8f274db0378mr367357b3a.20.1797900823568; 
 Mon, 21 Dec 2026 16:53:43 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.53.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:53:43 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Jay Chang <jay.chang@sifive.com>, Frank Chang <frank.chang@sifive.com>,
 Jim Shu <jim.shu@sifive.com>, Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 04/91] hw/dma/xilinx_axidma: Support 64-bit descriptor
 addressing in stream processing
Date: Tue, 22 Dec 2026 10:49:55 +1000
Message-ID: <20261222005122.284896-5-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42d.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jay Chang <jay.chang@sifive.com>

The Xilinx AXI DMA controller supports both 32-bit and 64-bit descriptor
addressing through register pairs (e.g., CURDESC/CURDESC_MSB and
TAILDESC/TAILDESC_MSB). However, the original implementation only handled
32-bit addresses correctly in the stream processing functions.

This resulted in MEMTX_DECODE_ERROR when the DMA engine attempted to
access buffer descriptors at invalid addresses, breaking network operations
like DHCP and ping.

Signed-off-by: Jay Chang <jay.chang@sifive.com>
Reviewed-by: Frank Chang <frank.chang@sifive.com>
Reviewed-by: Jim Shu <jim.shu@sifive.com>
Acked-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261015033733.35116-2-jay.chang@sifive.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 hw/dma/xilinx_axidma.c | 42 ++++++++++++++++++++++++++++++------------
 1 file changed, 30 insertions(+), 12 deletions(-)

diff --git a/hw/dma/xilinx_axidma.c b/hw/dma/xilinx_axidma.c
index 22dec8b3eb2f..45fd2e45c1e8 100644
--- a/hw/dma/xilinx_axidma.c
+++ b/hw/dma/xilinx_axidma.c
@@ -181,6 +181,11 @@ static void stream_reset(struct Stream *s)
 {
     s->regs[R_DMASR] = DMASR_HALTED;  /* starts up halted.  */
     s->regs[R_DMACR] = 1 << 16; /* Starts with one in compl threshold.  */
+    /* Initialize descriptor registers to zero for both 32 and 64 bit */
+    s->regs[R_CURDESC] = 0;
+    s->regs[R_CURDESC + 1] = 0; /* CURDESC_MSB */
+    s->regs[R_TAILDESC] = 0;
+    s->regs[R_TAILDESC + 1] = 0; /* TAILDESC_MSB */
     s->sof = true;
 }
 
@@ -194,6 +199,16 @@ static inline int streamid_from_addr(hwaddr addr)
     return sid;
 }
 
+static inline hwaddr stream_desc_addr(struct Stream *s)
+{
+    return s->regs[R_CURDESC] | ((uint64_t)s->regs[R_CURDESC + 1] << 32);
+}
+
+static inline hwaddr stream_tail_addr(struct Stream *s)
+{
+    return s->regs[R_TAILDESC] | ((uint64_t)s->regs[R_TAILDESC + 1] << 32);
+}
+
 static MemTxResult stream_desc_load(struct Stream *s, hwaddr addr)
 {
     struct SDesc *d = &s->desc;
@@ -290,9 +305,9 @@ static void stream_complete(struct Stream *s)
 static void stream_process_mem2s(struct Stream *s, StreamSink *tx_data_dev,
                                  StreamSink *tx_control_dev)
 {
-    uint32_t prev_d;
-    uint32_t txlen;
+    uint32_t txlen, origin_txlen;
     uint64_t addr;
+    hwaddr curdesc;
     bool eop;
 
     if (!stream_running(s) || stream_idle(s) || stream_halted(s)) {
@@ -300,7 +315,8 @@ static void stream_process_mem2s(struct Stream *s, StreamSink *tx_data_dev,
     }
 
     while (1) {
-        if (MEMTX_OK != stream_desc_load(s, s->regs[R_CURDESC])) {
+        curdesc = stream_desc_addr(s);
+        if (MEMTX_OK != stream_desc_load(s, curdesc)) {
             break;
         }
 
@@ -314,6 +330,7 @@ static void stream_process_mem2s(struct Stream *s, StreamSink *tx_data_dev,
         }
 
         txlen = s->desc.control & SDESC_CTRL_LEN_MASK;
+        origin_txlen = txlen;
 
         eop = stream_desc_eof(&s->desc);
         addr = s->desc.buffer_address;
@@ -334,13 +351,13 @@ static void stream_process_mem2s(struct Stream *s, StreamSink *tx_data_dev,
         }
 
         /* Update the descriptor.  */
-        s->desc.status = txlen | SDESC_STATUS_COMPLETE;
-        stream_desc_store(s, s->regs[R_CURDESC]);
+        s->desc.status = origin_txlen | SDESC_STATUS_COMPLETE;
+        stream_desc_store(s, curdesc);
 
         /* Advance.  */
-        prev_d = s->regs[R_CURDESC];
         s->regs[R_CURDESC] = s->desc.nxtdesc;
-        if (prev_d == s->regs[R_TAILDESC]) {
+        s->regs[R_CURDESC + 1] = s->desc.nxtdesc >> 32;
+        if (curdesc == stream_tail_addr(s)) {
             s->regs[R_DMASR] |= DMASR_IDLE;
             break;
         }
@@ -350,16 +367,17 @@ static void stream_process_mem2s(struct Stream *s, StreamSink *tx_data_dev,
 static size_t stream_process_s2mem(struct Stream *s, unsigned char *buf,
                                    size_t len, bool eop)
 {
-    uint32_t prev_d;
     unsigned int rxlen;
     size_t pos = 0;
+    hwaddr curdesc;
 
     if (!stream_running(s) || stream_idle(s) || stream_halted(s)) {
         return 0;
     }
 
     while (len) {
-        if (MEMTX_OK != stream_desc_load(s, s->regs[R_CURDESC])) {
+        curdesc = stream_desc_addr(s);
+        if (MEMTX_OK != stream_desc_load(s, curdesc)) {
             break;
         }
 
@@ -388,13 +406,13 @@ static size_t stream_process_s2mem(struct Stream *s, unsigned char *buf,
 
         s->desc.status |= s->sof << SDESC_STATUS_SOF_BIT;
         s->desc.status |= SDESC_STATUS_COMPLETE;
-        stream_desc_store(s, s->regs[R_CURDESC]);
+        stream_desc_store(s, curdesc);
         s->sof = eop;
 
         /* Advance.  */
-        prev_d = s->regs[R_CURDESC];
         s->regs[R_CURDESC] = s->desc.nxtdesc;
-        if (prev_d == s->regs[R_TAILDESC]) {
+        s->regs[R_CURDESC + 1] = s->desc.nxtdesc >> 32;
+        if (curdesc == stream_tail_addr(s)) {
             s->regs[R_DMASR] |= DMASR_IDLE;
             break;
         }
-- 
2.56.1


