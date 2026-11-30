Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8D1606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F9adVwRv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzIs-0007XZ-IE; Mon, 30 Nov 2026 06:12:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xXzIr-0007XP-Gg
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:12:13 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xXzIp-0000lP-Rx
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:12:13 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-385d8a00598so17803498eec.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 03:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796037130; x=1796641930; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lWsCRHxG8kaaIyP1ZE7M8dICrsd616VMfJzCCZvJuWA=;
 b=F9adVwRv7ouHlB0lBdgYdigzXZXT/8tJoN/8nKoXxk7WVQUhuBtyobOw6fVmRNdRF2
 wNTTBZc92EJGnQEzVn5dCSuJw7Lrj6hf1pa045cbPEm8r3lCCgmyRDXGSZIqNhvt6K/L
 LD+DEGtOTqS/ineOzsLQEU1sKmdGdzazl8mTnWHNXH6NmGr+7MXpMZv4pIAakPB9kTO+
 bFocOLpcMQQgyo84njrEo5yrfhgVk+hQb9vM4wrG5HvHaF9Q4Tb29TzgRqsu8XLGj98r
 U3Jy3I8mML/pqOtU2pXJ2wH9gSm9hKzLRZ0bo+Qq5OFKOuOO1dSn8zkxqXDO9TjzKzwJ
 pOag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037130; x=1796641930;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lWsCRHxG8kaaIyP1ZE7M8dICrsd616VMfJzCCZvJuWA=;
 b=cUNgmDsSOHOZOnOgeMqJWnYjxXYVSWP5mTbtynQH62GJ2zJ3eL49RRi7J+QVWCoF9s
 ql/UVnz6Bljd+rDEi72WgB3k69DhoffcTgFJoRUKlJVP5NMwbIL/ejXIxQKFjUHX8rrJ
 hrVoEPsjFmFoNIwB1kDp/WFewV/OYmzrfId6O9Hm9Jk3T46P7HMlhrW7l+iPJzKlwH4Z
 Lo3CZ1Ua6f4D6CAK5iUGUxKBc/nYwLkeLLkWr0DqfGd96hOek5GGqtm9NYCM9NH22FC5
 IsJKytM25LcOSsHDOgCQd+3VvvDm5FNUyO6XRdF/oFWKs0byEI+VlDJG2pjJC5JHgmhE
 HVpg==
X-Gm-Message-State: APuU4Z/rR9oEdoErd0MQqiIKboQ9ya26yWLm0qhCHL9zGueWwNbQN3eR
 KuQGciqd0hr5+4OrQN8adiTWzgXkRw2Y1YLx2nTfso27dT49hHSA+Ve0+oiErgDdtlk=
X-Gm-Gg: AZFdTZdoQyBDWg5DBVvdQts3Cj78twviroISEPDEi9fPMhNFz6dZjc5wj+3pPQ43vLA
 ydU80rocRASt3CRdowSA637okSUVr5BzUivflDDF7Z9RvQJUHM1pFATuYuMk6JyCePWDc59wRZR
 5LNTenKNE5MFgTc8dBudk+se3FEsZ4W2k+jI0+y/zt97XxRnQYfL/Gdfapkvfg1I+CRWFRJtfws
 WGaTZxJ6kp1h8T/hoUE8ULeantRvUqLNEYLar0d5oa+e+GqpDJC1RQW+rU43ZRejmw7rDFCar5x
 GjLHE+D9MqyPyj5LJ5pSMcxul276cAmLJHgZ9NSn/s/Tq4ZgkpKU+d2mJoQrSr84Jqy5qL0D9HR
 nfoG3t+b6OZh05Rni0dmdlqjTm9ZuTON+kJVriuXBBPFcgzWx4PuwCRcmF9PvTLDkeWCPwsaVpt
 F1+qPn7RS15PjXwdQg1zb2YxLCYyr1YkLnZYQaN5rnqle3cmpSDS8JRQkMVbjfT/ftBVrKrAkOP
 RiFW2O5dKKdlUjhYsKpsJvdMC+0nDRiZaezPB6SShNREGlfO2kY/Iy/ZQ5YPxfvMf5isMaTsa3m
 ozk+YYAQ9LXkvlCkPmBxQRLxyEgIg3lZsNz6hplIxwRLwcKH1RtcE1H7xR0aUlMqZUQX1UEGQZH
 fDlHtZHgaG5kVgqCth12fZyecacA5q4hRcphDbnPEqlWzbSWSh3LxHKdoQTsfGqyeG9MVxpkDc5
 3FI4S6Lsk+Rt97WF/5jOBx9rnoKTx5G4lX3GJl80BO3aoor6rVZlGQDNYWnfU=
X-Received: by 2002:a05:693c:8948:20b0:386:b08e:4b7b with SMTP id
 5a478bee46e88-386b08e4e93mr23671267eec.29.1796037130248; 
 Mon, 30 Nov 2026 03:12:10 -0800 (PST)
Received: from localhost.localdomain ([182.156.3.86])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386d605c894sm41886305eec.2.2026.11.30.03.12.05
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 30 Nov 2026 03:12:09 -0800 (PST)
From: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>
To: qemu-devel@nongnu.org
Cc: Pavel Pisa <pisa@cmp.felk.cvut.cz>,
 Francisco Iglesias <francisco.iglesias@amd.com>,
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>,
 Jiri Novak <jnovak@fel.cvut.cz>,
 Jan Charvat <jancharvat.charvat@gmail.com>,
 Michal Lenc <michallenc7@gmail.com>, Ondrej Ille <ondrej.ille@gmail.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH v3 1/2] hw/net/can/ctucan: send a Ready TXT buffer that has
 priority 0
Date: Mon, 30 Nov 2026 16:41:54 +0530
Message-ID: <20261130111155.17021-2-puranikyashaswinsharma@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130111155.17021-1-puranikyashaswinsharma@gmail.com>
References: <20261130111155.17021-1-puranikyashaswinsharma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=puranikyashaswinsharma@gmail.com; helo=mail-dy1-x1329.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

ctucan_send_ready_buffers() starts each round with tx_prio_max = 0 and
takes a Ready buffer only when its priority is higher. A Ready buffer
with priority 0 is never picked. It stays Ready and the frame is never
sent.

The CTU CAN FD datasheet (v2.7.0, section 2.9) has no such rule. The
Ready buffer with the highest priority is sent, and of two buffers with
equal priority the one with the lower index goes first. TX_PRIORITY
resets to 0 for every buffer but the first. Linux does not hit this
with four buffers, because it rotates the priorities 7 down to 4.

Select the first Ready buffer regardless of its priority. Replace it
only for a strictly higher priority, so that the lower index still goes
first when priorities are equal.

Fixes: aa406e8b7ecd ("hw/net/can: CTU CAN FD IP open hardware core emulation.")
Suggested-by: Pavel Pisa <pisa@cmp.felk.cvut.cz>
Signed-off-by: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>
---
v3: No change to this patch. Patch 2/2 adds a qtest. On master
    9751c6235807 it fails without this patch and passes with it.
v2: Use the unset buffer index to recognize the first candidate and
    leave the priority types unchanged (Pavel Pisa).

Tested with this change on v6.2.0, where this function is the same as
on master. Guest: QNX 8.0 on ctucan_pci, connected to a host vcan. A
small program writes the registers directly, with no driver loaded.

  one buffer Ready, priority 0:    before: stays Ready, no frame
                                   after:  TX OK, frame on the bus
  four buffers Ready, priority 0:  before: none sent
                                   after:  all sent, lowest index first
  priorities 0, 0 and 5:           before: only the priority 5 buffer
                                   after:  priority 5 first, then the
                                           other two, lowest index first
  one buffer Ready, priority 3:    sent before and after

The test suite of our QNX driver (43 tests) passes with the change.

 hw/net/can/ctucan_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/net/can/ctucan_core.c b/hw/net/can/ctucan_core.c
index f6ff4ad..380a3ee 100644
--- a/hw/net/can/ctucan_core.c
+++ b/hw/net/can/ctucan_core.c
@@ -259,7 +259,7 @@ static void ctucan_send_ready_buffers(CtuCanCoreState *s)
                 continue;
             }
             prio = (s->tx_priority.u32 >> (i * 4)) & 0x7;
-            if (tx_prio_max < prio) {
+            if (tx_prio_max < prio || buff2tx_idx == -1) {
                 tx_prio_max = prio;
                 buff2tx_idx = i;
             }
-- 
2.56.1


