Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 159B1606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgwwOjea
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2Ox-0003lc-UG; Mon, 30 Nov 2026 09:30:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xY2Ot-0003kb-66
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:30:40 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xY2Ok-0003dw-Nl
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:30:35 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-386ab9ab619so15651438eec.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796049029; x=1796653829; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FvZhjfwW6YVdoVH22/Sib8yLYTtJbwwHgf6S/0jO5fQ=;
 b=VgwwOjealyf+8dR0+AdzLq5J+aQtUykQGbJjDosAopSxX58DyF0p2A3iY5y3wWmQ87
 jzSJOZx2UKYlLC5w6QHiVWovhVhBpM7bflHN7yId2ikrWwmtNQsM+sDQwynmJ1JEitUm
 l6/4qUazdiEHoDpIXO7lOXpTFA1EsISWFdftbisphU2EEn9ZPwcGlxERTX8/gHjX0Q7F
 DGMTef+iT+PRi+i4YFSGgM4OlMoK7zrchnOqzenlNc8vgiNax3ZQ4JRxcwPtgf5m8fTO
 E2GTaNJWBMUQFOu3k9ODL3HoD26MJ2NhYgViNH7mxHDUATX+x0CQAZrGJrjz87C42ZOP
 Ry5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796049029; x=1796653829;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FvZhjfwW6YVdoVH22/Sib8yLYTtJbwwHgf6S/0jO5fQ=;
 b=omBXMNCfvFELSrOLhNOiZRQZqbD5luWSL80vf13nRPOuQUlHVJpknOGeDdIW03qP/X
 ZfON3oHLomfYvYjGLCDS3FEr/Yvbq0+5025FtrhP7Lfs7KckuBfPhVFiYWG3hUOg0lHQ
 d9wbDBj3keyD+0yqCaserImvqEwUBb4KPT+cxdIPKVKeFriV5lYaNrYRDGypNVDoSbl6
 wzEZDlmW/QsQbckjzU6MW0ojiBqOCPn2lTMMdHTLhLGDcaL5qArMuNNJqZ6ozyqVNIpZ
 M1oDc15RiuOoS+AHAF3kaHANzCPWHExjaEpeK1cGDN13AmLy1ovfRav8/w8ka8qAhByL
 Gd/w==
X-Gm-Message-State: APuU4Z/nfdJ0hcEVd7Fal2NjPFKtcfEcZqS1aXYjLWSXQr6+odpXycPw
 vcK08NL0o6dh8Mmwf1nEObyPkhrNQDeeDsVSdRLoykHHjLVbTOzAyTbTm6zpPTuPd4Q=
X-Gm-Gg: AZFdTZchgCuptSSMWBfdAwiHrd4ntGWbVklS1KBHxEAN5Kv44cUmS2KgCxVCcPHcroC
 jCyim+X0LMZ8ThEGuaAEXr0WIBwqE7++b0FyRFLYHmM4Aa2kCj4xxbJMWjKcuX3CEqq8/3mAUqq
 N+8Dj1UHKemkXVuc/m4+K2aayc4dR9qM9552kURhIm3Roch5T3+gz7cLdwLqZj0Bk/n8ah4kzdO
 Z2YTtz13UXmFKBC7SqYziY77Eo2PbSq40ph1yltXUDGJlIxuVJ+Lp4dWXHNgZeNKMzoUwQQjwba
 OPSAIPQkO8IUF59eM6dnLtw95sNJ8gm1ICCDjG+CRXAlpROalmFn60j2kHVxI1iV+aGwGyZWyNz
 Vjp2gxfOgSItbmaeXAFCs89LEz6Jizisxh6JdtDtgdAKbddb0ejtB/GmZfCFRxv4V+vBnZiIe57
 XHF2jBIGREvTtHKEvBiotRB3S2eUvyXvodInCJUKqwUid/S9tgKX/WMOvTqxej36WWqPglacOX6
 JkB6PHAB2wmZXa1wfVaxHLdD93QKd9b/RXulLfTO9ySedONAxzwgGFeJgX0L4QSThWVELF5U7WN
 5fUbpeqwKSvcRKAUJgKUbbZcnu7KF6yBErOMdmcdbNuymqF23XSbiqwLBbgjZ5BoLw0H7HU2JQ8
 DuPj8PwS+8aJBnqOfxBYafcMHBQ6Gymf5jZOAER4LInaLayUbS7YSETHRC3kO8z5L2MnMCqonD4
 S8hpiNJJCIhBexGJw1Gw5PjfJNUXJTjTE1FCku5nrRiFuribKZMjh3RNIFDLbh0FNdVyu6zLBFb
 mKigB5S
X-Received: by 2002:a05:7301:391c:b0:384:df31:69fd with SMTP id
 5a478bee46e88-3856fb6a672mr37700909eec.14.1796049028461; 
 Mon, 30 Nov 2026 06:30:28 -0800 (PST)
Received: from localhost.localdomain ([182.156.3.86])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e7fc3sm89114353eec.8.2026.11.30.06.30.23
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 30 Nov 2026 06:30:28 -0800 (PST)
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
Subject: [PATCH v4 1/2] hw/net/can/ctucan: send a Ready TXT buffer that has
 priority 0
Date: Mon, 30 Nov 2026 20:00:14 +0530
Message-ID: <20261130143015.98626-2-puranikyashaswinsharma@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130143015.98626-1-puranikyashaswinsharma@gmail.com>
References: <20261130143015.98626-1-puranikyashaswinsharma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=puranikyashaswinsharma@gmail.com; helo=mail-dy1-x1336.google.com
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
Tested-by: Pavel Pisa <pisa@fel.cvut.cz>
Acked-by: Pavel Pisa <pisa@fel.cvut.cz>
---
v4: No change to the code. Add Tested-by and Acked-by from Pavel Pisa.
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


